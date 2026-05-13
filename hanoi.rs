fn hanoi(source: &str, target: &str, mid: &str, layers: u32) {
    if layers == 1 {
	println!("move {} to {}.", source, target);
    } else {
	hanoi(source, mid, target, layers - 1);
	println!("move {} to {}.", source, target);
	hanoi(mid, target, source, layers - 1);
    }
}

fn main() {
    hanoi("A", "C", "B", 5);
}
