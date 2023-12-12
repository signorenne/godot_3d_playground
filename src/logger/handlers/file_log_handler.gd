class_name FileLogHandler extends LogHandler

var _file: FileAccess = null

func _init(
	formatter: LogFormatter,
	fileDir: String = "res://logs/"
) -> void:
	super(formatter)
	var dt: String = Time.get_datetime_string_from_system()
	var filePath: String = fileDir + dt + ".log"
	_file = FileAccess.open(filePath, FileAccess.WRITE)
	assert(_file)

func _notification(what: int) -> void:
	if what == NOTIFICATION_PREDELETE:
		_file.close()

func publish(record: LogRecord) -> void:
	var output: String = _formatter.format(record)
	_file.store_line(output)
