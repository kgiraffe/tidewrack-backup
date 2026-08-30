extends Node
## Journal — discovered-logs system (Public Demo scaffold).
##
## Autoloaded as `Journal`. As the player examines objects, the dialogue
## "set_flag" hooks will record discovered entries here; the journal screen
## renders them.

signal entry_added(id: String)

var _entries: Array[String] = []


func discover(id: String) -> void:
	if id.is_empty() or id in _entries:
		return
	_entries.append(id)
	entry_added.emit(id)


func entries() -> Array[String]:
	return _entries.duplicate()


func has(id: String) -> bool:
	return id in _entries


func clear() -> void:
	_entries.clear()


func restore(raw: Variant) -> void:
	_entries.clear()
	if typeof(raw) != TYPE_ARRAY:
		return

	for value in raw:
		if typeof(value) != TYPE_STRING:
			continue
		var id: String = value
		if id.is_empty() or id in _entries:
			continue
		_entries.append(id)
