import type { ExtensionAPI } from "@earendil-works/pi-coding-agent";

const NOTIFICATION = "\x1b]777;notify;Pi;Ready for input\x07";

function wrapForTmux(sequence: string): string {
  return `\x1bPtmux;${sequence.replaceAll("\x1b", "\x1b\x1b")}\x1b\\`;
}

export default function (pi: ExtensionAPI) {
  pi.on("agent_settled", () => {
    if (!process.stdout.isTTY) return;
    process.stdout.write(process.env.PI_HOST_TMUX ? wrapForTmux(NOTIFICATION) : NOTIFICATION);
  });
}
