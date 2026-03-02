import React from "react";

interface IconProps {
    className?: string;
    size?: number;
}

/** 
 * Base dog silhouette (standing, profile view)
 * Used as a faded background for all region icons.
 */
const DogBase = ({ opacity = 0.25, className = "text-gray-500" }) => (
    <g opacity={opacity} className={className} fill="currentColor">
        {/* Body */}
        <rect x="10" y="11" width="14" height="7" rx="3.5" />
        {/* Head */}
        <circle cx="9" cy="9" r="3" />
        {/* Snout */}
        <rect x="4" y="8" width="6" height="3" rx="1.5" />
        {/* Ear */}
        <path d="M 8.5 6.5 Q 11 6 11 10 Q 9 9 8.5 6.5 Z" />
        {/* Foreleg */}
        <rect x="9.5" y="15" width="2.5" height="11" rx="1.25" />
        {/* Hindleg */}
        <ellipse cx="21" cy="15" rx="2.5" ry="4" />
        <rect x="20" y="18" width="2.5" height="8" rx="1.25" />
        {/* Tail */}
        <path
            d="M 23 12 Q 27 10 28 13"
            stroke="currentColor"
            strokeWidth="2"
            strokeLinecap="round"
            fill="none"
        />
    </g>
);

export function EyeIcon({ className = "", size = 28 }: IconProps) {
    return (
        <svg width={size} height={size} viewBox="0 0 32 32" className={className}>
            <DogBase />
            <g className="text-emerald-400" fill="currentColor">
                <circle cx="8" cy="8.5" r="1.5" />
                <circle cx="8" cy="8.5" r="3" fill="none" stroke="currentColor" strokeWidth="0.5" />
            </g>
        </svg>
    );
}

export function OralCavityIcon({ className = "", size = 28 }: IconProps) {
    return (
        <svg width={size} height={size} viewBox="0 0 32 32" className={className}>
            <DogBase />
            <g className="text-emerald-400" fill="currentColor">
                {/* Highlight Snout */}
                <rect x="3.5" y="7.5" width="6.5" height="4" rx="1.5" />
                {/* Mouth/jaw line detail for contrast */}
                <line x1="4" y1="10.5" x2="8" y2="10.5" stroke="#161616" strokeWidth="1" strokeLinecap="round" />
            </g>
        </svg>
    );
}

export function ThoracicLimbIcon({ className = "", size = 28 }: IconProps) {
    return (
        <svg width={size} height={size} viewBox="0 0 32 32" className={className}>
            <DogBase />
            <g className="text-emerald-400" fill="currentColor">
                {/* Highlight Foreleg & Shoulder */}
                <rect x="9" y="14.5" width="3.5" height="12" rx="1.25" />
                <circle cx="10.75" cy="14.5" r="2.5" />
            </g>
        </svg>
    );
}

export function TrunkIcon({ className = "", size = 28 }: IconProps) {
    return (
        <svg width={size} height={size} viewBox="0 0 32 32" className={className}>
            <DogBase />
            <g className="text-emerald-400" fill="currentColor">
                {/* Highlight trunk area */}
                <rect x="11.5" y="11" width="9" height="7" rx="3.5" />
                {/* Rib lines for contrast/medical look */}
                <line x1="13.5" y1="12" x2="13.5" y2="17" stroke="#161616" strokeWidth="1.2" opacity="0.6" strokeLinecap="round" />
                <line x1="16" y1="12" x2="16" y2="17" stroke="#161616" strokeWidth="1.2" opacity="0.6" strokeLinecap="round" />
                <line x1="18.5" y1="12" x2="18.5" y2="17" stroke="#161616" strokeWidth="1.2" opacity="0.6" strokeLinecap="round" />
            </g>
        </svg>
    );
}

export function PelvicLimbIcon({ className = "", size = 28 }: IconProps) {
    return (
        <svg width={size} height={size} viewBox="0 0 32 32" className={className}>
            <DogBase />
            <g className="text-emerald-400" fill="currentColor">
                {/* Highlight Hindleg & Pelvis */}
                <ellipse cx="21" cy="15" rx="3" ry="4.5" />
                <rect x="19.5" y="18" width="3.5" height="8.5" rx="1.25" />
            </g>
        </svg>
    );
}
