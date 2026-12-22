# Bloxfruit Modular Structure

แยกจากไฟล์เดี่ยวเป็นโมดูลตามหน้าที่:
- `loader.luau`: Bootstrap, cleanup, โหลด `CrystalUI`, โหลดโมดูลตามลำดับ dependency, ผูก `State.Logic` และ `StopAll`
- `config/seas.luau` & `config/quests.luau`: ตาราง Sea, Boss, Quest, Style, StatMap
- `core/state.luau`: State กลาง (`Flags`, `Runs`, `Cfg`, `Target`, `Quest`, `Logic`, `Pending`)
- `core/remote.luau`: `Net`, `CommF_`, `invoke`, `callTimeout`, `HitToken` hook, Anti-AFK
- `core/visual.luau`: `DisableFx`, `FlyHighlight`, สถานะการ์ด
- `systems/movement.luau`: `tweenTo`, `Zone`, `Noclip`, `HoverBV`
- `systems/pull.luau`: `ownsMob` (คูลดาวน์ `SimulationRadius` 1s), `pickTarget`, `BringMob`, `checkNoHit`
- `systems/combat.luau`: `equipWeapon`, `collectTargets`, `evenOutTargets`, `swing`, `fastAttack`
- `systems/quest.luau`: Sea resolution, `buildQuestList`, `hasActiveQuest`, `farmLoop`
- `systems/boss.luau`: Boss selection & `bossLoop`
- `systems/stats_shop.luau`: `AutoStats`, `BuyHaki`, `BuyStyle`
- `systems/server.luau`: Teleport NPC/Island, Rejoin, HopServer
- `ui/tabs.luau`: สร้าง UI controls ทั้งหมดและผูกกับ `State`
