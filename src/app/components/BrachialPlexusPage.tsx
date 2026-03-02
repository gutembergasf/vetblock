import { useState } from "react";
import { useNavigate } from "react-router";
import { Home, Play, Star, Menu } from "lucide-react";
import { ImageWithFallback } from "./figma/ImageWithFallback";

const sonoImage1 =
  "https://images.unsplash.com/photo-1691935152546-3a9e05f4010b?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHx1bHRyYXNvdW5kJTIwc29ub2dyYXBoeSUyMG1lZGljYWwlMjBncmF5c2NhbGV8ZW58MXx8fHwxNzcyMzcyMDY0fDA&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral";

const anatomyImage =
  "https://images.unsplash.com/photo-1725399078960-7bb17a7d1653?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxuZXJ2ZSUyMGFuYXRvbXklMjBtZWRpY2FsJTIwZHJhd2luZyUyMHNrZXRjaHxlbnwxfHx8fDE3NzIzNzIwNzF8MA&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral";

const procedureImage =
  "https://images.unsplash.com/photo-1602897837037-40503e19a24f?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHx2ZXRlcmluYXJ5JTIwYW5lc3RoZXNpYSUyMG5lZWRsZSUyMGluamVjdGlvbiUyMGRvZ3xlbnwxfHx8fDE3NzIzNzIwNjV8MA&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral";

type TabId = "video" | "sono1" | "sono2" | "anatomy";

interface SideTab {
  id: TabId;
  icon: React.ReactNode;
  label: string;
}

const sideTabs: SideTab[] = [
  {
    id: "video",
    icon: (
      <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
        <path d="M15 10l4.553-2.276A1 1 0 0121 8.618v6.764a1 1 0 01-1.447.894L15 14" strokeLinecap="round" strokeLinejoin="round" />
        <rect x="3" y="6" width="12" height="12" rx="2" strokeLinecap="round" strokeLinejoin="round" />
      </svg>
    ),
    label: "Video",
  },
  {
    id: "sono1",
    icon: (
      <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
        <path d="M5 12h14M5 12a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v4a2 2 0 01-2 2M5 12a2 2 0 00-2 2v4a2 2 0 002 2h14a2 2 0 002-2v-4a2 2 0 00-2-2" strokeLinecap="round" strokeLinejoin="round" />
        <circle cx="9" cy="8" r="1" fill="currentColor" />
        <circle cx="9" cy="16" r="1" fill="currentColor" />
      </svg>
    ),
    label: "Sonoanatomy 1",
  },
  {
    id: "sono2",
    icon: (
      <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
        <path d="M12 18.5A6.5 6.5 0 105.5 12" strokeLinecap="round" />
        <path d="M12 14a2 2 0 100-4 2 2 0 000 4z" strokeLinecap="round" />
        <path d="M2 12h3M12 2v3" strokeLinecap="round" />
      </svg>
    ),
    label: "Sonoanatomy 2",
  },
  {
    id: "anatomy",
    icon: (
      <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
        <circle cx="12" cy="5" r="3" />
        <path d="M12 8v6M8 21l2-7h4l2 7M6 12h12" strokeLinecap="round" strokeLinejoin="round" />
      </svg>
    ),
    label: "Anatomy",
  },
];

const sonoLegend1 = [
  { color: "#facc15", label: "Brachial plexus" },
  { color: "#ef4444", label: "Axillary artery" },
  { color: "#3b82f6", label: "Axillary vein" },
  { color: "#22c55e", label: "Scalene muscle" },
];

const sonoLegend2 = [
  { color: "#facc15", label: "Nerve roots C6-C8, T1" },
  { color: "#ef4444", label: "Axillary artery" },
  { color: "#a855f7", label: "First rib" },
  { color: "#22c55e", label: "Scalene muscle" },
];

const anatomyLegend = [
  { key: "BP", label: "Brachial plexus" },
  { key: "AA", label: "Axillary artery" },
  { key: "AV", label: "Axillary vein" },
  { key: "SM", label: "Scalene muscle" },
  { key: "FR", label: "First rib" },
  { key: "SC", label: "Scapula" },
];

export default function BrachialPlexusPage() {
  const navigate = useNavigate();
  const [activeTab, setActiveTab] = useState<TabId>("video");
  const [showLabels, setShowLabels] = useState(true);

  const renderContent = () => {
    switch (activeTab) {
      case "video":
        return (
          <div className="flex-1 flex flex-col items-center justify-center relative bg-black">
            <ImageWithFallback
              src={procedureImage}
              alt="Brachial plexus block procedure"
              className="w-full h-full object-cover opacity-80"
            />
            {/* Play overlay */}
            <div className="absolute inset-0 flex items-center justify-center">
              <div className="w-16 h-16 rounded-full bg-white/20 backdrop-blur-sm flex items-center justify-center border border-white/30">
                <Play className="w-8 h-8 text-white ml-1" fill="white" />
              </div>
            </div>
            <div className="absolute bottom-0 left-0 right-0 bg-gradient-to-t from-black/80 to-transparent p-4">
              <p className="text-white text-[13px]">Video: Brachial plexus block technique in dogs</p>
              <p className="text-gray-400 text-[11px] mt-1">Ultrasound-guided axillary approach</p>
              {/* Fake progress bar */}
              <div className="mt-3 flex items-center gap-2">
                <span className="text-[10px] text-gray-400">0:00</span>
                <div className="flex-1 h-1 bg-[#333] rounded-full">
                  <div className="w-0 h-full bg-emerald-500 rounded-full" />
                </div>
                <span className="text-[10px] text-gray-400">2:35</span>
              </div>
            </div>
          </div>
        );

      case "sono1":
        return (
          <div className="flex-1 flex flex-col bg-black relative">
            <div className="flex-1 relative">
              <div className="absolute top-3 left-3 text-white text-[13px] z-10 bg-black/50 px-2 py-0.5 rounded">
                Med.
              </div>
              <div className="absolute top-3 right-20 text-white text-[13px] z-10 bg-black/50 px-2 py-0.5 rounded">
                Lat.
              </div>
              <ImageWithFallback
                src={sonoImage1}
                alt="Brachial plexus sonoanatomy 1"
                className="w-full h-full object-cover"
              />
            </div>
            {/* Legend panel */}
            <div className="absolute right-0 top-10 w-[140px] bg-[#1a1a1a]/90 backdrop-blur-sm p-3 rounded-l-lg">
              <button
                onClick={() => setShowLabels(!showLabels)}
                className="text-[12px] text-white bg-[#333] px-3 py-1.5 rounded mb-3 w-full hover:bg-[#444] transition-colors"
              >
                {showLabels ? "Show All" : "Hide"}
              </button>
              {showLabels && (
                <div className="space-y-2.5">
                  <p className="text-[11px] text-gray-300 border-b border-[#444] pb-1">Block view</p>
                  {sonoLegend1.map((item) => (
                    <div key={item.label} className="flex items-start gap-2">
                      <div
                        className="w-3 h-3 rounded-full mt-0.5 shrink-0"
                        style={{ backgroundColor: item.color }}
                      />
                      <span className="text-[11px] text-gray-200">{item.label}</span>
                    </div>
                  ))}
                </div>
              )}
            </div>
          </div>
        );

      case "sono2":
        return (
          <div className="flex-1 flex flex-col bg-black relative">
            <div className="flex-1 relative">
              <div className="absolute top-3 left-3 text-white text-[13px] z-10 bg-black/50 px-2 py-0.5 rounded">
                Cranial
              </div>
              <div className="absolute top-3 right-20 text-white text-[13px] z-10 bg-black/50 px-2 py-0.5 rounded">
                Caudal
              </div>
              <ImageWithFallback
                src={sonoImage1}
                alt="Brachial plexus sonoanatomy 2"
                className="w-full h-full object-cover brightness-90 contrast-110"
                style={{ filter: "brightness(0.85) contrast(1.15) hue-rotate(10deg)" }}
              />
            </div>
            {/* Legend panel */}
            <div className="absolute right-0 top-10 w-[140px] bg-[#1a1a1a]/90 backdrop-blur-sm p-3 rounded-l-lg">
              <button
                onClick={() => setShowLabels(!showLabels)}
                className="text-[12px] text-white bg-[#333] px-3 py-1.5 rounded mb-3 w-full hover:bg-[#444] transition-colors"
              >
                {showLabels ? "Show All" : "Hide"}
              </button>
              {showLabels && (
                <div className="space-y-2.5">
                  <p className="text-[11px] text-gray-300 border-b border-[#444] pb-1">Needle path</p>
                  {sonoLegend2.map((item) => (
                    <div key={item.label} className="flex items-start gap-2">
                      <div
                        className="w-3 h-3 rounded-full mt-0.5 shrink-0"
                        style={{ backgroundColor: item.color }}
                      />
                      <span className="text-[11px] text-gray-200">{item.label}</span>
                    </div>
                  ))}
                </div>
              )}
            </div>
          </div>
        );

      case "anatomy":
        return (
          <div className="flex-1 flex flex-col bg-black relative">
            <div className="flex-1 relative">
              <div className="absolute top-3 left-3 text-white text-[13px] z-10 bg-black/50 px-2 py-0.5 rounded">
                Med.
              </div>
              <div className="absolute top-3 right-20 text-white text-[13px] z-10 bg-black/50 px-2 py-0.5 rounded">
                Lat.
              </div>
              <ImageWithFallback
                src={anatomyImage}
                alt="Brachial plexus anatomy - illustration"
                className="w-full h-full object-cover"
              />
            </div>
            {/* Anatomy legend */}
            <div className="absolute right-0 top-10 w-[140px] bg-[#1a1a1a]/90 backdrop-blur-sm p-3 rounded-l-lg">
              <button
                onClick={() => setShowLabels(!showLabels)}
                className="text-[12px] text-white bg-[#333] px-3 py-1.5 rounded mb-3 w-full hover:bg-[#444] transition-colors"
              >
                {showLabels ? "Show Labels" : "Hide Labels"}
              </button>
              {showLabels && (
                <div className="space-y-2.5">
                  {anatomyLegend.map((item) => (
                    <div key={item.key} className="flex items-start gap-2">
                      <span className="text-[12px] text-white shrink-0" style={{ minWidth: 24 }}>
                        {item.key} :
                      </span>
                      <span className="text-[11px] text-gray-300">{item.label}</span>
                    </div>
                  ))}
                </div>
              )}
            </div>
          </div>
        );
    }
  };

  return (
    <div className="min-h-screen bg-[#121212] text-white flex flex-col max-w-md mx-auto">
      {/* Header */}
      <header className="flex items-center justify-between px-4 py-2.5 bg-[#1a1a1a] border-b border-[#333]">
        <button
          onClick={() => navigate("/thoracic-limb")}
          className="w-8 h-8 rounded-full bg-[#2a2a2a] flex items-center justify-center hover:bg-[#333] transition-colors"
        >
          <Menu className="w-4 h-4 text-gray-300" />
        </button>
        <h1 className="text-[13px] text-white text-center flex-1 px-2">
          Brachial Plexus - {sideTabs.find((t) => t.id === activeTab)?.label}
        </h1>
        <div className="flex items-center gap-2">
          <button className="w-8 h-8 rounded-full bg-[#2a2a2a] flex items-center justify-center">
            <Star className="w-4 h-4 text-gray-400" />
          </button>
        </div>
      </header>

      {/* Main Content Area */}
      <div className="flex-1 flex overflow-hidden" style={{ height: "calc(100vh - 49px)" }}>
        {/* Side Navigation */}
        <div className="w-14 bg-[#1a1a1a] border-r border-[#2a2a2a] flex flex-col items-center py-2 gap-1 shrink-0">
          {sideTabs.map((tab) => (
            <button
              key={tab.id}
              onClick={() => setActiveTab(tab.id)}
              className={`w-11 h-11 rounded-lg flex items-center justify-center transition-all ${activeTab === tab.id
                ? "bg-[#333] text-white shadow-lg shadow-emerald-900/20 ring-1 ring-emerald-500/30"
                : "text-gray-500 hover:bg-[#252525] hover:text-gray-300"
                }`}
              title={tab.label}
            >
              <div className="w-6 h-6">{tab.icon}</div>
            </button>
          ))}
        </div>

        {/* Content */}
        <div className="flex-1 flex flex-col overflow-hidden">{renderContent()}</div>
      </div>
    </div>
  );
}
