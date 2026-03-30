package tenacity

func Tenacity(task func() error) error {
	err := task()
	if err != nil {
		return Tenacity(task)
	}
	return nil
}
