import { createBrowserRouter } from "react-router";
import HomePage from "./components/HomePage";
import RegionListPage from "./components/RegionListPage";
import BlockDetailPage from "./components/BlockDetailPage";

export const router = createBrowserRouter([
  {
    path: "/",
    Component: HomePage,
  },
  {
    path: "/:regionId",
    Component: RegionListPage,
  },
  {
    path: "/:regionId/:blockId",
    Component: BlockDetailPage,
  },
]);
