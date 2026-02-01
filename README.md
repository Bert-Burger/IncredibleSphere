# IncredibleSphere
This sphere is so incredible!

This will change how the world renders spheres (for the better)

An Icosphere is made by recursively splitting the faces of an icosahedron (20 sides shape made up of equilateral triangles). Each of these triangles are split into 4 equal equilateral triangles, that are then distorted to the surface of a sphere. This distortion step results in some triangles being slightly larger or smaller than others.  These different size faces are then repeatedly split again, resulting in many different size triangles. After the first few splits, the difference in size from the smallest to largest face is shown below:

    For split 0,  0.00% diff in size. There are 20 faces at this step
    For split 1, 20.31% diff in size. There are 80 faces at this step
    For split 2, 27.45% diff in size. There are 320 faces at this step
    For split 3, 29.40% diff in size. There are 1,280 faces at this step
    For split 4, 29.89% diff in size. There are 5,120 faces at this step
    For split 5, 30.02% diff in size. There are 20,480 faces at this step
    For split 6, 30.05% diff in size. There are 81,920 faces at this step
    For split 7, 30.06% diff in size. There are 327,680 faces at this step
    For split 8, 30.06% diff in size. There are 1,310,720 faces at this step
    For split 9, 30.06% diff in size. There are 5,242,880 faces at this step

The vast majority of this difference occurs from the first two splits when the larger faces have to distort more to reach the surface of the sphere (the have a larger [excess](https://mathworld.wolfram.com/SphericalExcess.html)).  Rather than split a face into 4 triangles, this code splits it into 9, and applies predistortion (based on excess) to minimize the XXX (what are we going to minimize? Variance?)

    Traditional   
           /\               
          /  \              
         /____\               
        /\    /\               
       /  \  /  \               
      /____\/____\    
    
     New way   
               /\               
              /  \              
             /____\               
            /\    /\               
           /  \  /  \               
          /____\/____\ 
         /\    /\    /\                
        /  \  /  \  /  \               
       /____\/____\/____\            
