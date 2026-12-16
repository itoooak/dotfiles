import { o, platform } from "temzdf";

o.keyscrollsmooth = false;

if (platform.os === "windows") {
  o.shell = ["pwsh.exe", "-NoLogo"];
}
