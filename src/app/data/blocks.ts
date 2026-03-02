export interface Block {
    id: string;
    label: string;
    description: string;
    available: boolean;
}

export interface Region {
    id: string;
    label: string;
    icon: string;
    blocks: Block[];
}

export const regionsData: Record<string, Region> = {
    eye: {
        id: "eye",
        label: "Eye",
        icon: "👁️",
        blocks: [
            {
                id: "infratrochlear-nerve-block",
                label: "Infratrochlear Nerve Block",
                description: "Ultrasound-guided infratrochlear nerve block",
                available: true,
            },
            {
                id: "peribulbar-nerve-block",
                label: "Peribulbar Nerve Block",
                description: "Peribulbar regional anesthesia technique",
                available: true,
            },
            {
                id: "retrobulbar-nerve-block",
                label: "Retrobulbar Nerve Block",
                description: "Retrobulbar regional anesthesia technique",
                available: true,
            },
        ],
    },
    "oral-cavity": {
        id: "oral-cavity",
        label: "Oral Cavity",
        icon: "🦷",
        blocks: [
            {
                id: "palatine-nerve-block",
                label: "Palatine Nerve Block",
                description: "Caudal and rostral palatine nerve block",
                available: true,
            },
            {
                id: "inferior-alveolar-nerve-block",
                label: "Inferior Alveolar Nerve Block",
                description: "Caudal inferior alveolar nerve block",
                available: true,
            },
            {
                id: "middle-mental-nerve-block",
                label: "Middle Mental Nerve Block",
                description: "Mental nerve regional block",
                available: true,
            },
        ],
    },
    "thoracic-limb": {
        id: "thoracic-limb",
        label: "Thoracic Limb",
        icon: "🐾",
        blocks: [
            {
                id: "brachial-plexus-block",
                label: "Brachial Plexus Block",
                description: "Ultrasound-guided brachial plexus block",
                available: true,
            },
            {
                id: "rumm-block",
                label: "RUMM Block",
                description: "Radial, ulnar, median and musculocutaneous block",
                available: true,
            },
        ],
    },
    trunk: {
        id: "trunk",
        label: "Trunk",
        icon: "🫁",
        blocks: [
            {
                id: "intercostal",
                label: "Intercostal Block",
                description: "Intercostal nerve block",
                available: true,
            },
            {
                id: "paravertebral",
                label: "Paravertebral Block",
                description: "Thoracic paravertebral nerve block",
                available: true,
            },
            {
                id: "tap-block",
                label: "TAP Block",
                description: "Transversus abdominis plane block",
                available: true,
            },
        ],
    },
    "pelvic-limb": {
        id: "pelvic-limb",
        label: "Pelvic Limb",
        icon: "🦵",
        blocks: [
            {
                id: "lumbar-plexus",
                label: "Lumbar Plexus Block",
                description: "Ultrasound-guided lumbar plexus block",
                available: true,
            },
            {
                id: "femoral-nerve-block",
                label: "Femoral Nerve Block",
                description: "Femoral nerve regional block",
                available: true,
            },
            {
                id: "sciatic-nerve-block",
                label: "Sciatic Nerve Block",
                description: "Sciatic nerve regional block",
                available: true,
            },
        ],
    },
};
