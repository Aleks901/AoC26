def process(text: str) -> str:
    crates = {}
    for x in text.split():
        id = int(x)
        crates[id] = crates.get(id, 0) + 1

    ids = list(crates)

    for i in range(len(ids)):
        best = i
        for j in range(i + 1, len(ids)):
            if crates[ids[j]] < crates[ids[best]]:
                best = j
        ids[i], ids[best] = ids[best], ids[i]

    return str(ids[0] * ids[1] * ids[2])