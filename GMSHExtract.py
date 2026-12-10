import gmsh
import numpy as np
import os, sys
from tkinter import filedialog

def GetMesh(filename):
    gmsh.initialize(argv=[])
    gmsh.option.setNumber('General.Verbosity', 1) # 1: +errors, 2: +warnings, 3: +direct, 4: +information, 5: +status, 99: +debug)
    gmsh.logger.start()
    gmsh.open(filename)
    if len(gmsh.model.mesh.getNodes()[0]) == 0 : # if file is a .geo
        raise TypeError("mesh file not valid")
    

    
    GetNodesResult = gmsh.model.mesh.getNodes()
    NodesTags = GetNodesResult[0]
    NodesCoordinates = GetNodesResult[1]

    physicalGroups = gmsh.model.getPhysicalGroups()

    entities = gmsh.model.getEntities(2)

    ConditionNodeTags = {} #dictionnary will contains all the information
    for e in physicalGroups: # gives nodes bellonging to different physicalGroup
        nodeTagsFromPG, coordinatesFromPG = gmsh.model.mesh.getNodesForPhysicalGroup(e[0],e[1])
        ConditionNodeTags[gmsh.model.getPhysicalName(e[0],e[1])] = nodeTagsFromPG


    elemTags = []
    elemNodeTags = []
    for h in range(len(entities)):
        elemTypes, tempo1, tempo2 = gmsh.model.mesh.getElements(2,entities[h][1])
        elemTags.extend(np.int_(tempo1[0]))
        elemNodeTags.extend(np.int_(tempo2[0]))

    for i in range(len(elemTags)): # control orientation of elements to avoid potential issue
        NodeA = int(elemNodeTags[i*3])
        NodeB = int(elemNodeTags[i*3+1])
        NodeC = int(elemNodeTags[i*3+2])
        ax, ay, az = NodesCoordinates[(NodeA-1)*3:(NodeA)*3]
        bx, by, bz = NodesCoordinates[(NodeB-1)*3:(NodeB)*3]
        cx, cy, cz = NodesCoordinates[(NodeC-1)*3:(NodeC)*3]
        Normal = (bx - ax) * (cy - ay) - (cx - ax) * (by - ay)
        if Normal < 0 : #need to reverse the element
            raise TypeError("Wrong definition of the mesh (reverse normal)")
            tempo = elemNodeTags[i*3+1]
            elemNodeTags[i*3+1] = elemNodeTags[i*3+2]
            elemNodeTags[i*3+2] = tempo
    elemNodeTags = np.array(elemNodeTags)
    gmsh.finalize

    return NodesTags, NodesCoordinates, elemTags, elemNodeTags, ConditionNodeTags

#if __name__ == '__main__':
#    filename = filedialog.askopenfilename(title = "INPUT MSH FILE",filetypes = (("Gmsh FILE","*.msh"),("all files",'*.*')))
#    filename = os.path.abspath(os.path.join(filename)) 
#    NodesTags, NodesCoordinates, elemTags, elemNodeTags, ConditionNodeTags = GetMesh(filename)