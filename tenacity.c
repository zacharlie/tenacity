void *tenacity(void *(*task)(int *), int *err) {
    void *result = task(err);
    if (*err) {
        *err = 0;
        return tenacity(task, err);
    }
    return result;
}
