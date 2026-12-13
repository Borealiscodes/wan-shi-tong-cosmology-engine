#!/usr/bin/env bash
set -euo pipefail

mkdir -p src/core src/physics src/render src/audio data docs test

cat << 'EOF' > package.json
{
  "name": "wan-shi-tong-cosmology-engine",
  "version": "0.1.0-spec",
  "private": true,
  "type": "module",
  "description": "Zero-float Q16.16 deterministic cosmology, cellular sheaf, and somatic chakra observatory engine (Post-Episode 2 Viewing Freeze).",
  "scripts": {
    "test": "node --test test/*.mjs"
  },
  "engines": {
    "node": ">=20.0.0"
  },
  "license": "MIT"
}
EOF

cat << 'EOF' > data/cosmology-baseline-ep2.json
{
  "meta": {
    "project": "wan-shi-tong-cosmology-engine",
    "max_episode": "S01E02",
    "spoiler_lock": true,
    "code_generation_freeze": true,
    "provenance": {
      "creative_source": "Avatar Studios / Nickelodeon (DiMartino, Konietzko, Sethi, Spaulding, Zuckerman, Wynn)",
      "mathematical_lineage": "Flyxion (@standardgalactic), The Preservation of Heterogeneity (Dec 2026)",
      "software_lineage": "Borealiscodes (ndh-game-dev-kit, tome-of-eternal-holonomy, Spectral-Labyrinth-Engine)"
    }
  },
  "celestial_cycles": [
    { "id": "tui_la_lunar", "period_days": 28, "source": "ATLA Book 1/2" },
    { "id": "solar_eclipse_black_sun", "mechanism": "planetary_syzygy_shadow", "source": "ATLA Book 2: The Library" },
    { "id": "harmonic_convergence", "period_years": 10000, "mechanism": "full_planetary_alignment_spirit_portal_axis", "source": "LoK Book 2" }
  ],
  "somatic_chakras": [
    { "index": 1, "name": "Root", "element": "Earth", "driver": "Survival", "blockage": "Fear" },
    { "index": 2, "name": "Sacral", "element": "Water", "driver": "Pleasure", "blockage": "Guilt" },
    { "index": 3, "name": "Solar Plexus", "element": "Fire", "driver": "Willpower", "blockage": "Shame" },
    { "index": 4, "name": "Heart", "element": "Air", "driver": "Love", "blockage": "Grief" },
    { "index": 5, "name": "Throat", "element": "Sound", "driver": "Truth", "blockage": "Lies" },
    { "index": 6, "name": "Third Eye", "element": "Light", "driver": "Insight", "blockage": "Illusion" },
    { "index": 7, "name": "Crown", "element": "Thought", "driver": "Cosmic Energy", "blockage": "Earthly Attachment" }
  ],
  "seven_havens_ep2_observations": [
    "post_cataclysm_extreme_auroras",
    "geometric_destruction_anomaly_rhombus_motif",
    "seven_havens_barrier_topology"
  ]
}
EOF

for file in \
  src/core/q16_orrery.js \
  src/core/sheaf_portals.js \
  src/core/chakra_conduit.js \
  src/physics/aurora_laplacian.js \
  src/physics/hypergraph_havens.js \
  src/render/canvas_observatory.js \
  src/render/sensory_envelope.js \
  src/audio/stillness_bed.js \
  index.html \
  docs/COSMOLOGY_SOURCES.md \
  CONTRIBUTING.md
do
  cat << EOF > "$file"
// 🚧 UNDER CONSTRUCTION — POST-EPISODE 2 VIEWING PAUSE ⏸️
// Module: $file
// Status: Code generation intentionally frozen at Avatar: Seven Havens S01E02.
// Lineage: Avatar Studios | Flyxion (2026) | Borealiscodes (ndh-game-dev-kit)
EOF
done

cat << 'EOF' > test/test-spoiler-guard.mjs
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";

test("Spoiler Quarantine & Freeze: cosmology-baseline-ep2.json is capped at S01E02", () => {
  const raw = fs.readFileSync(new URL("../data/cosmology-baseline-ep2.json", import.meta.url), "utf8");
  const parsed = JSON.parse(raw);

  assert.equal(parsed.meta.max_episode, "S01E02", "Data substrate must not exceed S01E02");
  assert.equal(parsed.meta.spoiler_lock, true, "Spoiler lock must remain enabled");
  assert.equal(parsed.meta.code_generation_freeze, true, "Viewing pause freeze must remain documented");
  assert.equal(parsed.somatic_chakras.length, 7, "All 7 Guru Pathik chakras must be present");
  assert.doesNotMatch(raw, /S01E0[3-9]|S01E1[0-3]|Book 2/i, "Post-Episode 2 references forbidden");
});
EOF

echo "Scaffold complete. Run 'npm test' to verify the S01E02 spoiler quarantine."
