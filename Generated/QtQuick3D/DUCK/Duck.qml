import QtQuick
import QtQuick3D

Node {
    id: node

    // Resources
    property url textureData: "maps/textureData.jpg"
    Texture {
        id: _0_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData
    }

    // Nodes:
    Node {
        id: toy_Duck
        objectName: "Toy Duck"
        x: 0.5754327774047852
        y: 0.9898911714553833
        z: 0.23728179931640625
        scale.x: 11.0518
        scale.y: 11.0518
        scale.z: 11.0518
        Model {
            id: duck
            objectName: "duck"
            source: "meshes/duck_mesh.mesh"
            materials: [duck_material, du_material]
        }
    }

    Node {
        id: __materialLibrary__

        PrincipledMaterial {
            id: duck_material
            objectName: "duck"
            baseColorMap: _0_texture
            roughness: 0.5
            cullMode: PrincipledMaterial.NoCulling
            alphaMode: PrincipledMaterial.Opaque
        }

        PrincipledMaterial {
            id: du_material
            objectName: "du"
            baseColor: "#ffcccccc"
            roughness: 0.5
            cullMode: PrincipledMaterial.NoCulling
            alphaMode: PrincipledMaterial.Opaque
        }
    }

    // Animations:
}

/*##^##
Designer {
    D{i:0;cameraSpeed3d:25;cameraSpeed3dMultiplier:1}
}
##^##*/
