use jni::objects::JClass;
use jni::sys::{jfloat, jint, jlong};
use jni::JNIEnv;
use std::sync::Mutex;

const SWIPE_THRESHOLD: f32 = 120.0;
const HOLD_MILLIS: i64 = 300;

const ACTION_DOWN: jint = 0;
const ACTION_UP: jint = 1;
const ACTION_MOVE: jint = 2;

const RESULT_NONE: jint = 0;
const RESULT_BACK: jint = 1;
const RESULT_HOME: jint = 2;
const RESULT_RECENTS: jint = 3;

struct Gesture {
    start_x: f32,
    start_y: f32,
    start_time: i64,
    crossed: bool,
}

static GESTURE: Mutex<Gesture> = Mutex::new(Gesture {
    start_x: 0.0,
    start_y: 0.0,
    start_time: 0,
    crossed: false,
});

fn axis(edge: jint, dx: f32, dy: f32) -> f32 {
    match edge {
        0 => dx,
        1 => -dx,
        2 => -dy,
        _ => 0.0,
    }
}

fn pack(result: jint, progress: f32, crossed: bool) -> jint {
    let percent = (progress * 100.0) as jint;
    result | (percent << 8) | ((crossed as jint) << 16)
}

#[no_mangle]
pub extern "C" fn rimlauncher_core_version() -> u32 {
    2
}

#[no_mangle]
pub extern "system" fn Java_com_acee_rimlauncher_NativeCore_onTouch(
    _env: JNIEnv,
    _class: JClass,
    edge: jint,
    action: jint,
    x: jfloat,
    y: jfloat,
    time: jlong,
) -> jint {
    let mut gesture = match GESTURE.lock() {
        Ok(guard) => guard,
        Err(poisoned) => poisoned.into_inner(),
    };
    if action == ACTION_DOWN {
        gesture.start_x = x;
        gesture.start_y = y;
        gesture.start_time = time;
        gesture.crossed = false;
        return RESULT_NONE;
    }
    let travel = axis(edge, x - gesture.start_x, y - gesture.start_y);
    let progress = (travel / SWIPE_THRESHOLD).clamp(0.0, 1.0);
    if action == ACTION_MOVE {
        let newly_crossed = progress >= 1.0 && !gesture.crossed;
        if newly_crossed {
            gesture.crossed = true;
        }
        return pack(RESULT_NONE, progress, newly_crossed);
    }
    gesture.crossed = false;
    if action != ACTION_UP || progress < 1.0 {
        return RESULT_NONE;
    }
    let result = match edge {
        0 | 1 => RESULT_BACK,
        2 if time - gesture.start_time >= HOLD_MILLIS => RESULT_RECENTS,
        2 => RESULT_HOME,
        _ => RESULT_NONE,
    };
    pack(result, progress, false)
}
