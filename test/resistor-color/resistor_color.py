"""Module providing functions relating to resistor colors."""
from enum import unique, IntEnum
@unique
class ResistorColor(IntEnum):
    """Enumeration for resistor color bands."""
    black = 0
    brown = 1
    red = 2
    orange = 3
    yellow = 4
    green = 5
    blue = 6
    violet = 7
    grey = 8
    white = 9
def color_code(color: str) -> int:
    """Returns the value associated with a color band."""
    return ResistorColor[color]
def colors() -> list[str]:
    """Returns a list of all the different band colors."""
    return [color.name for color in ResistorColor]
