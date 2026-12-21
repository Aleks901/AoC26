def process(text: str) -> str:
    roygbv = ["r", "o", "y", "g", "b", "v"]
    distance = 0
    current_color = 0
    for char in text:
        color_index = roygbv.index(char)
        if current_color == color_index:
            distance += 6
        else:
            distance += (color_index - current_color) % 6
            current_color = color_index
        

    return str(distance)
