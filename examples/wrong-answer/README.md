# The proofs pass. How many seats are free?

A bus has eight seats. Seven are booked. A kiosk should show one free seat.
Two friends will board only if both can sit down.

```rust
#[unconfined]
fn main() {
    println!("{:?}", seats_left(8, 7));
}
```

```text
Some(1)
```

`Some(1)` means one seat is free. `None` means the count is impossible.
For a valid count, `seats_left` promises exactly the difference. It calls
`free`, whose promise says that free seats plus occupied seats equal capacity.

<details>
<summary>Start here in an empty folder. Paste once in Bash, then read on while it builds.</summary>

Use a fresh directory. Keep this page outside it. The archive includes
its own README. Allow 20 minutes. The first build took 4 min 40 s on
Ubuntu 24.04. A slower connection or machine can take longer.

Use x86-64 Linux with AVX2, Bash, curl, GNU tar, zstd, Git, Python 3,
GCC, G++, GNU sed, coreutils and cmp. Allow 16 GB of RAM and 15 GB of
free disk. This downloads Bazel 9.3.1
and an [unofficial Rattle build](https://github.com/BackendCat/rattle-prebuilt),
checks their hashes and builds the program. Bazel fetches dependencies.

```bash
(
set -e
mkdir seats kiosk
mkdir kiosk/{src,proofs} seats/{src,proofs}
for dir in seats kiosk; do
  echo 'pub from Rattle.core.specs.Lemmas.Auto use auto as default_tactic' > "$dir/proofs/Lib.antt"
done
cat > seats/MODULE.bazel <<'EOF'
module(name = "seats")
bazel_dep(name = "rattle")
EOF
cat > seats/BUILD.bazel <<'EOF'
load("@rattle//bazel:rules.bzl", "rattle_library")

rattle_library(name = "seats")
EOF
cat > seats/src/lib.rt <<'EOF'
#[total]
pub fn free(capacity: u8, used: u8) -> u8
    requires { used ≤ capacity }
    ensures { result + used ≡ capacity }
{
    capacity - used
}
EOF
cat > kiosk/MODULE.bazel <<'EOF'
module(name = "kiosk")
bazel_dep(name = "rattle")
bazel_dep(name = "seats")
local_path_override(module_name = "seats", path = "../seats")
local_path_override(module_name = "rattle", path = "../rattle")
EOF
cat > kiosk/BUILD.bazel <<'EOF'
load("@rattle//bazel:rules.bzl", "rattle_binary", "rattle_test")

rattle_binary(name = "kiosk", deps = ["@rattle//library/std", "@seats//:seats"])
rattle_test(name = "edges", crate = ":kiosk")
EOF
cat > kiosk/src/main.rt <<'EOF'
#[total]
fn seats_left(capacity: u8, used: u8) -> Option<u8>
    ensures accepted { used ≤ capacity → result ≡ Some (capacity - used) }
    ensures refused { capacity < used → result ≡ None }
{
    if used <= capacity { Some(seats::free(capacity, used)) } else { None }
}
#[test]
fn boundaries() {
    assert_eq!(seats_left(0, 0), Some(0));
    assert_eq!(seats_left(255, 0), Some(255));
    assert_eq!(seats_left(255, 255), Some(0));
    assert_eq!(seats_left(7, 8), None);
}
#[unconfined]
fn main() {
    println!("{:?}", seats_left(8, 7));
}
EOF
cat > first.rt <<'EOF'
#[total]
fn one_left() -> u8
    ensures { result ≡ 1 }
{
    seats::free(8, 7)
}

#[unconfined]
fn main() {
    println!("{}", one_left());
}
EOF
cp kiosk/src/main.rt display.rt
cp seats/src/lib.rt free.rt
cat > check <<'EOF'
set -eu
cd kiosk
../bazel --ignore_all_rc_files --host_jvm_args=-Xmx800m --max_idle_secs=300 build --jobs=1 //:kiosk
expected=1
if [ "${1:-}" != small ]; then
  expected='Some(1)'
  ../bazel --ignore_all_rc_files --host_jvm_args=-Xmx800m --max_idle_secs=300 test --jobs=1 --nocache_test_results //:edges
fi
status=0
(ulimit -f 400000; timeout 10 "$PWD/bazel-bin/kiosk") > actual || status=$?
printf 'Exit %s. Output follows.\n' "$status"
cat actual
test "$status" = 0
printf '%s\n' "$expected" | cmp - actual
EOF
curl -fsSL --retry 2 https://releases.bazel.build/9.3.1/release/bazel-9.3.1-linux-x86_64 -o bazel
echo '7f775b54bbec487efaf0f49ccda1d2ed02cd34f582edfdd6aeeec76e39ef585c  bazel' | sha256sum -c -
chmod +x bazel
curl -fsSL --retry 2 https://github.com/BackendCat/rattle-prebuilt/releases/download/rattle-3237c1496/rattle-3237c1496-linux-x86_64.tar.zst -o compiler.tar.zst
echo 'b731d6d0c3fdf9127c165cf757b36b632e22212b0be28afb4628922cb0bb698f  compiler.tar.zst' | sha256sum -c -
tar --zstd -xf compiler.tar.zst
bash check
)
```

</details>

## Guess before each edit

For each change, write down what stops it first. Will it be the proof
of `free`, the proof of its caller, a test or the comparison with the
screen? If it runs, write down the line you expect.

1. **Change the booking count.** Pass six instead of seven only in
   `println!`. The four assertions call `seats_left` with `(0, 0)`,
   `(255, 0)`, `(255, 255)` and `(7, 8)`.
2. **Change the calculation.** Switch to a smaller caller, `one_left`.
   It promises to return 1 from `free(8, 7)`. Make `free` return zero.
   Then let it promise only that the answer is at most the capacity.
   Finally remove the caller's promise too. Guess again at each step.

## Try both edits

Wait for a passing test and `Some(1)`. Stay in the starting folder.
Run one line at a time in interactive Bash. Some commands should fail.

- A failed build stops that run. Look for the function name and `goal`.
  A download error tells you nothing about a proof.
- `Exit 0` belongs to the kiosk. If `cmp` then says the lines differ,
  `bash check` exits 1. It expects exactly `Some(1)` and a newline.

```bash
sed -i 's/(8, 7)/(8, 6)/' kiosk/src/main.rt
bash check
cp display.rt kiosk/src/main.rt
```

The small caller prints a plain number. It has no tests. `bash check small`
checks its build, exit status and output against `1` with a newline.

```bash
cp first.rt kiosk/src/main.rt
bash check small
sed -i 's/capacity - used/0/' seats/src/lib.rt
bash check small
sed -i 's/result + used ≡ capacity/result ≤ capacity/' seats/src/lib.rt
bash check small
sed -i '/^    ensures/d' kiosk/src/main.rt
bash check small
cp free.rt seats/src/lib.rt
cp display.rt kiosk/src/main.rt
bash check
```

<details>
<summary>Check your guesses and try a repair</summary>

**The friends see two seats.** Both proofs and the test pass.
Six is a valid argument. The right answer for that argument is `Some(2)`.
Testing all 65,536 pairs of `u8` values still misses this. Such a test
calls `seats_left` itself. It never checks which pair `main` used.
The kiosk exits 0. Only `cmp` catches the error.

**Zero fails twice, for different reasons.** Look for `goal returns`.

1. `free` must work for every valid input. The prover can pick one
   seat and zero bookings, `(1, 0)`. Returning 0 breaks the equation.
2. The weaker promise admits 0. Now `one_left` fails. Its proof has to
   allow **any** result the library promises. You may see `2` in the
   error. Two is at most eight, and the caller needs exactly one.
3. Remove the caller's claim and the actual code prints `0` with
   status 0. Only the comparison fails. Restore the equation and
   subtraction together.

**Put the choice of seats under a proof.** In the restored
`kiosk/src/main.rt`, insert this before `#[unconfined]`.

```rust
#[total]
fn ticket() -> Option<u8>
    ensures { result ≡ Some 1 }
{
    seats_left(8, 7)
}
```

Change the print line to `println!("{:?}", ticket());`. Run `bash check`.
Change 7 to 6 inside `ticket` and run again. Its return goal fails.

Restore 7. Try `println!("{:?}", seats_left(8, 6));` and run again.
The proof of `ticket` cannot force `main` to call it. Keep the independent
check of the whole line and exit status. It covers this one run.
To return to the original without `ticket`, run
`cp display.rt kiosk/src/main.rt && bash check`.

</details>

**One mistake was ours.** Before release, our mail checker showed
`UNCLEAR` for an ordinary sender name such as `"Shop, Inc."`.
The [proof](https://github.com/BackendCat/dkim/blob/42e9e222537241e5fdd329c2e449bc8e1a8d6efa/evidence/src/lib.rt#L345-L350)
said what followed **if** it found an address. It could miss one.
[The revised parser](https://github.com/BackendCat/dkim/blob/v0.2.0/docs/from.md#which-from-is-clear)
accepts that name.

## Try this on your program

1. For one real input, what should a person see, and how do you know?
2. What other result could still satisfy every written promise?
3. Who checks the arguments, the exact output and the exit status together?

## Where to go next

For a first proof, [Rattle School](https://github.com/rattle-school/rattle-starter)
automates setup. [RattleBench](https://github.com/rattle-stack/rattlebench)
grades callers across two library releases.
[rattle-audit](https://github.com/dhruvildarji/rattle-audit) can ask
Rattle whether a new contract still gives the old guarantee.
