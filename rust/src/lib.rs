use jni::objects::JClass;
use jni::sys::{jfloat, jint, jlong};
use jni::JNIEnv;
use std::sync::Mutex;

const SWIPE_THRESHOLD: f32 = 120.0;
const HOLD_MILLIS: i64 = 300;

const ACTION_DOWN: jint = 0;
const ACTION_UP: jint = 1;

const RESULT_NONE: jint = 0;
const RESULT_BACK: jint = 1;
const RESULT_HOME: jint = 2;
const RESULT_RECENTS: jint = 3;

struct Gesture {
    start_x: f32,
    start_y: f32,
    start_time: i64,
}

static GESTURE: Mutex<Gesture> = Mutex::new(Gesture {
    start_x: 0.0,
    start_y: 0.0,
    start_time: 0,
});

#[no_mangle]
pub extern "C" fn rimlauncher_core_version() -> u32 {
    1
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
        return RESULT_NONE;
    }
    if action != ACTION_UP {
        return RESULT_NONE;
    }
    let dx = x - gesture.start_x;
    let dy = y - gesture.start_y;
    match edge {
        0 if dx > SWIPE_THRESHOLD => RESULT_BACK,
        1 if -dx > SWIPE_THRESHOLD => RESULT_BACK,
        2 if -dy > SWIPE_THRESHOLD => {
            if time - gesture.start_time >= HOLD_MILLIS {
                RESULT_RECENTS
            } else {
                RESULT_HOME
            }
        }
        _ => RESULT_NONE,
    }
}
