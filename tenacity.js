function tenacity(task) {
    try {
        return task();
    } catch (e) {
        return tenacity(task);
    }
}
