def tenacity(task):
    try:
        return task()
    except Exception as e:
        return tenacity(task)
