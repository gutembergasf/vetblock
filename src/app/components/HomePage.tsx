import { useNavigate } from "react-router";
import { Info, Dog } from "lucide-react";
import {
  EyeIcon,
  OralCavityIcon,
  ThoracicLimbIcon,
  TrunkIcon,
  PelvicLimbIcon,
} from "./icons/RegionIcons";

const regions = [
  {
    id: "eye",
    label: "Eye",
    Icon: EyeIcon,
    description: "Ophthalmic regional blocks",
    disabled: false,
  },
  {
    id: "oral-cavity",
    label: "Oral Cavity",
    Icon: OralCavityIcon,
    description: "Dental and oral regional blocks",
    disabled: false,
  },
  {
    id: "thoracic-limb",
    label: "Thoracic Limb",
    Icon: ThoracicLimbIcon,
    description: "Forelimb regional blocks",
    disabled: false,
  },
  {
    id: "trunk",
    label: "Trunk",
    Icon: TrunkIcon,
    description: "Thoracic and abdominal wall blocks",
    disabled: false,
  },
  {
    id: "pelvic-limb",
    label: "Pelvic Limb",
    Icon: PelvicLimbIcon,
    description: "Hindlimb regional blocks",
    disabled: false,
  },
];

export default function HomePage() {
  const navigate = useNavigate();

  return (
    <div className="min-h-screen bg-[#0d0d0d] text-white flex flex-col max-w-md mx-auto">
      {/* Header */}
      <header className="flex items-center justify-between px-5 py-4 bg-[#141414] border-b border-[#222]">
        <div className="flex items-center gap-3">
          <div className="w-10 h-10 rounded-xl bg-gradient-to-br from-emerald-500 to-teal-700 flex items-center justify-center shadow-lg shadow-emerald-900/30">
            <Dog className="w-6 h-6 text-white" />
          </div>
          <div>
            <h1 className="text-[16px] font-semibold tracking-wide text-white" style={{ fontFamily: "'Inter', system-ui, sans-serif" }}>
              VetBlock
            </h1>
            <p className="text-[10px] text-emerald-400/70 tracking-wider uppercase">
              Veterinary Regional Anesthesia
            </p>
          </div>
        </div>
        <button className="w-9 h-9 rounded-full bg-[#1e1e1e] flex items-center justify-center border border-[#2a2a2a] hover:border-[#444] transition-colors">
          <Info className="w-4 h-4 text-gray-500" />
        </button>
      </header>

      {/* Section Title */}
      <div className="px-5 pt-6 pb-2">
        <h2
          className="text-[11px] text-emerald-500/60 uppercase tracking-[0.2em] font-medium"
          style={{ fontFamily: "'Inter', system-ui, sans-serif" }}
        >
          Body Regions
        </h2>
      </div>

      {/* Region List */}
      <div className="flex-1 px-5">
        {regions.map((region, index) => {
          const RegionIcon = region.Icon;
          return (
            <button
              key={region.id}
              onClick={() => !region.disabled && navigate(`/${region.id}`)}
              className={`w-full flex items-center gap-4 py-4 px-3 transition-all duration-200 ${index < regions.length - 1 ? "border-b border-[#1e1e1e]" : ""
                } ${region.disabled
                  ? "opacity-30 cursor-not-allowed"
                  : "hover:bg-[#161616] active:bg-[#1a1a1a] cursor-pointer rounded-xl hover:border-transparent"
                }`}
              disabled={region.disabled}
            >
              {/* Icon container */}
              <div className="w-11 h-11 rounded-xl bg-[#161616] border border-[#252525] flex items-center justify-center shrink-0">
                <RegionIcon size={24} className="text-emerald-400" />
              </div>
              {/* Text */}
              <div className="flex-1 text-left">
                <span
                  className="text-white text-[15px] font-medium"
                  style={{ fontFamily: "'Inter', system-ui, sans-serif" }}
                >
                  {region.label}
                </span>
                <p
                  className="text-[11px] text-gray-500 mt-0.5"
                  style={{ fontFamily: "'Inter', system-ui, sans-serif" }}
                >
                  {region.description}
                </p>
              </div>
              {/* Chevron */}
              <svg
                className="w-4 h-4 text-[#333]"
                fill="none"
                viewBox="0 0 24 24"
                stroke="currentColor"
                strokeWidth={2}
              >
                <path strokeLinecap="round" strokeLinejoin="round" d="M9 5l7 7-7 7" />
              </svg>
            </button>
          );
        })}
      </div>

      {/* Footer */}
      <footer className="px-5 py-5 text-center border-t border-[#1a1a1a]">
        <p
          className="text-[9px] text-gray-600 uppercase tracking-widest"
          style={{ fontFamily: "'Inter', system-ui, sans-serif" }}
        >
          VetBlock v1.0 — Pocket Guide for Regional Nerve Blocks
        </p>
      </footer>
    </div>
  );
}
