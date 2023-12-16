class_name LogFormatter extends RefCounted

func format(record: LogRecord) -> String:
	return record._message
