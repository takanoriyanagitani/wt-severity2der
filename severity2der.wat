(module
  (func $enum2choice (export "enum2choice") (param $enum i32) (result i32)
    ;; unsp  0 -> 80 00
    ;; trac  1 -> 81 00
    ;; debu  5 -> 82 00
    ;; info  9 -> 83 00
    ;; warn 13 -> 84 00
    ;; erro 17 -> 85 00
    ;; fata 21 -> 86 00

    (local $h4bit i32)

    ;; phf: 0xf & ($e ^ ($e >> 3))
    ;; 0  -> 0 1  -> 1
    ;; 5  -> 5
    ;; 9  -> 8
    ;; 13 -> c
    ;; 17 -> 3
    ;; 21 -> 7
    local.get $enum
    i32.const 3
    i32.shr_u
    local.get $enum
    i32.xor
    i32.const 0x0f
    i32.and
    local.set $h4bit

    ;; LUT
    ;;  0 -> 0 -> 0x00
    ;;  1 -> 1 -> 0x01
    ;;  5 -> 5 -> 0x02
    ;;  9 -> 8 -> 0x03
    ;; 13 -> c -> 0x04
    ;; 17 -> 3 -> 0x05
    ;; 21 -> 7 -> 0x06

    ;;             w    i f d  e t
    ;;             d    9 l 5  h 1
    ;;          fedc ba98 7654 3210
    i64.const 0x0004_0003_6020_5010

    local.get $h4bit
    i32.const 2
    i32.shl
    i64.extend_i32_u
    i64.shr_u
    i32.wrap_i64
    i32.const 0x0f
    i32.and

    i32.const 0x80
    i32.or
  )
)
