import { useNavigate, useParams } from "react-router";
import { Home, ChevronRight } from "lucide-react";
import { regionsData } from "../data/blocks";

export default function RegionListPage() {
    const navigate = useNavigate();
    const { regionId } = useParams<{ regionId: string }>();

    const region = regionId ? regionsData[regionId] : null;

    if (!region) {
        return (
            <div className="min-h-screen bg-[#121212] text-white flex items-center justify-center flex-col gap-4">
                <p className="text-gray-400 text-[15px]">Region not found.</p>
                <button
                    onClick={() => navigate("/")}
                    className="px-4 py-2 bg-emerald-600 rounded-lg text-white text-[13px]"
                >
                    Go Home
                </button>
            </div>
        );
    }

    return (
        <div className="min-h-screen bg-[#121212] text-white flex flex-col max-w-md mx-auto">
            {/* Header */}
            <header className="flex items-center gap-3 px-4 py-3 bg-[#1a1a1a] border-b border-[#333]">
                <button
                    onClick={() => navigate("/")}
                    className="w-9 h-9 rounded-full bg-[#2a2a2a] flex items-center justify-center hover:bg-[#333] transition-colors"
                >
                    <Home className="w-5 h-5 text-gray-300" />
                </button>
                <div className="flex items-center gap-2 flex-1 justify-center pr-9">
                    <span className="text-2xl">{region.icon}</span>
                    <h1 className="text-[15px] text-white">{region.label}</h1>
                </div>
            </header>

            {/* Subtitle */}
            <div className="px-4 pt-5 pb-3">
                <h2 className="text-[13px] text-gray-400 uppercase tracking-widest">Available blocks</h2>
            </div>

            {/* Block List */}
            <div className="flex-1 px-4">
                {region.blocks.map((block) => (
                    <button
                        key={block.id}
                        onClick={() => block.available && navigate(`/${regionId}/${block.id}`)}
                        className={`w-full flex items-center gap-4 py-4 px-4 border-b border-[#2a2a2a] transition-colors ${block.available
                                ? "hover:bg-[#1e1e1e] active:bg-[#252525] cursor-pointer"
                                : "opacity-40 cursor-not-allowed"
                            }`}
                        disabled={!block.available}
                    >
                        <div className="flex-1 text-left">
                            <span className="text-white text-[15px]">{block.label}</span>
                            <p className="text-[11px] text-gray-500 mt-0.5">{block.description}</p>
                        </div>
                        <ChevronRight className="w-5 h-5 text-gray-500" />
                    </button>
                ))}
            </div>
        </div>
    );
}
