function hanoi(source, target, mid, layers) {
    if (layers == 1) {
	console.log(`move ${source} to ${target}.`);
    } else {
	hanoi(source, mid, target, layers - 1);
	console.log(`move ${source} to ${target}.`);
	hanoi(mid, target, source, layers - 1);
    }
}

hanoi("A", "C", "B", 5);
