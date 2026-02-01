import numpy as np
import matplotlib.pyplot as plt
import matplotlib.colors as mcolors
from mpl_toolkits.mplot3d.art3d import Poly3DCollection
from icosphere import icosphere


def sphereicalMidpoint(a, b):
    
    m = (a + b) / 2
    return m / np.linalg.norm(m)

def getDeltaValue(a, b, c, scale=0.1):
    
    ab = np.linalg.norm(a - b)
    bc = np.linalg.norm(b - c)
    ca = np.linalg.norm(c - a)
    total = ab + bc + ca
    delta = (ab - bc) / total
    return np.clip(delta, -scale, scale)

def midpointOnPlane(a, b, c, delta=0.0):
    
    
    m = sphereicalMidpoint(a, b)
    
    
    normal = np.cross(b - a, c - a)
    normal /= np.linalg.norm(normal)
    
    tangent = a - m
    tangent -= np.dot(tangent, normal) * normal
    tangent /= np.linalg.norm(tangent)
    
    m_biased = m + delta * tangent
    return m_biased / np.linalg.norm(m_biased)

def subdivideTrianglesEvenly(a, b, c):
    
    delta = getDeltaValue(a, b, c, scale=0.1)
    
    ab = midpointOnPlane(a, b, c, delta)
    bc = midpointOnPlane(b, c, a, delta)
    ca = midpointOnPlane(c, a, b, delta)
    
    tris = [
        [a, ab, ca],
        [ab, b, bc],
        [ca, bc, c],
        [ab, bc, ca]
    ]
    return tris

nu = 2
vertices, faces = icosphere(nu=nu)

colors = plt.cm.tab20(np.linspace(0, 1, 20))
face_colors = np.repeat(colors, faces.shape[0] // 20 + 1, axis=0)[:faces.shape[0]]

triangles = []
tri_colors = []

for f_idx, f in enumerate(faces):
    a, b, c = vertices[f]
    new_tris = subdivideTrianglesEvenly(a, b, c)
    triangles.extend(new_tris)
    tri_colors.extend([face_colors[f_idx]] * len(new_tris))

triangles = np.array(triangles)
tri_colors = np.array(tri_colors)


fig = plt.figure(figsize=(8, 8))
ax = fig.add_subplot(111, projection='3d')

mesh = Poly3DCollection(triangles)
mesh.set_edgecolor("k")
mesh.set_linewidth(0.2)


light = mcolors.LightSource(azdeg=60, altdeg=30)
v0 = triangles[:, 0]
v1 = triangles[:, 1]
v2 = triangles[:, 2]
normals = np.cross(v1 - v0, v2 - v0)
norms = np.linalg.norm(normals, axis=1, keepdims=True)
normals /= np.maximum(norms, 1e-12)

intensity = light.shade_normals(normals)
rgb = light.blend_hsv(tri_colors[:, np.newaxis, :], intensity[:, np.newaxis, np.newaxis])
rgba = np.concatenate((rgb, np.ones((rgb.shape[0], 1, 1))), axis=2)
mesh.set_facecolor(rgba.reshape(-1, 4))

ax.add_collection3d(mesh)

ax.set_xlim(-1, 1)
ax.set_ylim(-1, 1)
ax.set_zlim(-1, 1)
ax.set_box_aspect((1, 1, 1))
ax.set_xticks([-1, 0, 1])
ax.set_yticks([-1, 0, 1])
ax.set_zticks([-1, 0, 1])
ax.set_title(f"Icosphere nu={nu}")

plt.show()
