import { readFile } from "node:fs/promises";

(async () => {
  /** @type {string} */
  const wasm = "./severity2der.wasm";

  const pbytes = readFile(wasm);
  const pwasm = pbytes.then(WebAssembly.instantiate);

  const { module, instance } = await pwasm;
  const { exports } = instance;
  const { enum2choice } = exports;

  /** @type {string[]} */
  const args = process.argv.slice(2);

  const sarg = args[0] ?? "0";
  const iarg = Number.parseInt(sarg);

  const der0pad = enum2choice(iarg);
  const buf = Buffer.allocUnsafe(4);
  buf.writeInt32LE(der0pad);
  const der = buf.subarray(0,2);
  process.stdout.write(der)

})();
