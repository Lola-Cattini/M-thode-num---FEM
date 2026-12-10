from GMSHExtract import GetMesh


if __name__ == '__main__':
    filename = "geo/cercle.msh"
    GetMesh(filename)

    NodesTags, NodesCoordinates, elemTags, elemNodeTags, ConditionNodeTags = GetMesh(filename)

    print("NodesTags: ", NodesTags)


