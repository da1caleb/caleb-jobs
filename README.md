# Caleb Jobs – Multi-Delivery Civilian Job for FiveM

**Author:** da1caleb  
**Version:** 1.1.1  
**Framework Supported:** ESX & QBCore  
**License:** Free to use and modify – all rights assigned to da1caleb  

`caleb-jobs` is a fully immersive, civilian-focused delivery job resource for FiveM.  
It adds 5 interactive delivery jobs: Parcel Delivery, Grocery Delivery, Restaurant Delivery, Express Parcel Delivery, and Construction Site Delivery.

**Features:**  
- Interactive delivery menu / UI  
- Spawn vehicles for each job  
- **Pickup and drop-off points use ox_target** for realistic interaction  
- Pick up packages with carrying animations and prop  
- Drop-off scanning/unloading mini-game  
- Blips for pickup and delivery locations  
- Fully namespaced as `caleb-jobs`  
- Works for both ESX and QBCore frameworks  

**Installation:**  
1. Place the `caleb-jobs` folder in your `resources` directory  
2. Add `ensure caleb-jobs` to your `server.cfg`  
3. Set your framework in `config.lua` (`Config.Framework = 'esx'` or `'qbcore'`)  
4. Start your server  

**Usage:**  
- Go to the delivery hub in Los Santos: `-46.5, -1750.3, 29.4`  
- Press E to open the delivery menu and select a job  
- Spawned vehicle will appear  
- **Interact with the package at the pickup point using ox_target**  
- **Deliver the package to the drop-off point using ox_target**  
- Complete the scan/unload mini-game to earn your reward  

**Customization:**  
- Jobs, rewards, vehicles, and coordinates can be edited in `config.lua`  
- Uniforms can also be customized under `Config.Uniform`  
- Mini-game success chance can be adjusted in `client.lua` (`ScanPackageMiniGame` function)  

**Credits:**  
- Script created by **da1caleb**  
- Free to use, modify, and distribute  
- Fully compatible with ESX, QBCore, and ox_target  

**Support:**  
For issues or suggestions, contact **da1caleb**