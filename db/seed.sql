BEGIN;

-- Clear the tables
TRUNCATE TABLE categories, manufacturers, products RESTART IDENTITY CASCADE;

INSERT INTO categories (name, description, image_url)
  VALUES
  (
    'CPUs',
    'Central Processing Units: The brains of the machine.',
    'https://cdna.pcpartpicker.com/static/forever/img/nav-cpu-2023.png'
  ),
  (
    'GPUs',
    'Graphics Processing Units: Used to display graphics on a screen',
    'https://cdna.pcpartpicker.com/static/forever/img/nav-videocard-2023.png'
  ),
  (
    'Motherboards',
    'The base circuit to which all components are connected.',
    'https://cdna.pcpartpicker.com/static/forever/img/nav-motherboard-2023.png'
  ),
  (
    'Memory',
    'Temporarily hold data for computation.',
    'https://cdna.pcpartpicker.com/static/forever/img/nav-memory-2023.png'
  ),
  (
    'Storage',
    'Store and persist data for the long term.',
    'https://cdna.pcpartpicker.com/static/forever/img/nav-ssd-2023.png'
  ),
  (
    'Coolers',
    'Manage the temperatures for seamless operation.',
    'https://cdna.pcpartpicker.com/static/forever/img/nav-cpucooler-2023.png'
  ),
  (
    'Power Supplies',
    'Distribute the necessary power to the components.',
    'https://cdna.pcpartpicker.com/static/forever/img/nav-powersupply-2023.png'
  ),
  (
    'Cases',
    'Hold all the components in a nice enclosure',
    'https://cdna.pcpartpicker.com/static/forever/img/nav-case-2023.png'
  );

INSERT INTO manufacturers (name, description, image_url)
  VALUES
  (
    'AMD',
    'Advanced Micro Devices, Inc. develops central processing units (CPUs), graphics processing units (GPUs), field-programmable gate arrays (FPGAs), system-on-chips (SoCs), and high-performance computer components.',
    'https://upload.wikimedia.org/wikipedia/commons/7/7c/AMD_Logo.svg'
  ),
  (
    'Intel',
    'Intel Corporation designs, manufactures, and sells computer components such as central processing units (CPUs) and related products for business and consumer markets.',
    'https://upload.wikimedia.org/wikipedia/commons/8/85/Intel_logo_2023.svg'
  ),
  (
    'Nvidia',
    'Nvidia Corporation develops graphics processing units (GPUs), systems on chips (SoCs), and application programming interfaces (APIs) for data science, high-performance computing, video games, and mobile and automotive applications.',
    'https://upload.wikimedia.org/wikipedia/commons/a/a4/NVIDIA_logo.svg'
  ),
  (
    'Asus',
    'ASUSTeK Computer Inc. is a Taiwanese multinational computer, phone hardware and electronics manufacturer.',
    'https://upload.wikimedia.org/wikipedia/commons/2/2e/ASUS_Logo.svg'
  ),
  (
    'Gigabyte',
    'GIGA-BYTE Technology Co., Ltd. is a Taiwanese manufacturer and distributor of computer hardware, with its principal business in motherboards.',
    'https://upload.wikimedia.org/wikipedia/commons/c/c3/Gigabyte_Technology_logo_20080107.svg'
  ),
  (
    'MSI',
    'Micro-Star International Co., Ltd. is a Taiwanese multinational corporation which designs, develops, and provides computer hardware, related products, and services.',
    'https://upload.wikimedia.org/wikipedia/commons/9/91/Micro-Star_International_logo.svg'
  ),
  (
    'ASRock',
    'ASRock Inc. is a Taiwanese manufacturer of motherboards, industrial PCs and home theater PCs (HTPC).',
    'https://upload.wikimedia.org/wikipedia/commons/e/ed/ASRock_logo.svg'
  ),
  (
    'Corsair',
    'Corsair Gaming, Inc. is an American computer peripherals and gaming brand.',
    'https://upload.wikimedia.org/wikipedia/commons/2/2c/Corsair_2020_logo.svg'
  ),
  (
    'Micron',
    'Micron Technology, Inc. is an American multinational semiconductor company that manufactures computer memory and computer data storage products, including dynamic random-access memory (DRAM), flash memory, and solid-state drives (SSDs).',
    'https://upload.wikimedia.org/wikipedia/commons/1/16/Micron_Technology_logo_2024.svg'
  ),
  (
    'Samsung',
    'Samsung Electronics Co., Ltd. is a South Korean multinational major appliance and consumer electronics corporation.',
    'https://upload.wikimedia.org/wikipedia/commons/b/b7/Samsung_Black_icon.svg'
  ),
  (
    'Seagate',
    'Seagate Technology Holdings plc is an American data storage company.',
    'https://upload.wikimedia.org/wikipedia/commons/7/7f/Seagate_logo.svg'
  ),
  (
    'Western Digital',
    'Western Digital Corporation, doing business as WD, is an American data storage company, and is one of the world''s largest manufacturers of hard disk drives (HDDs).',
    'https://upload.wikimedia.org/wikipedia/commons/9/9c/WD_Logo.svg'
  ),
  (
    'NZXT',
    'NZXT, Inc. is an American computer hardware manufacturer for computer cases, components, and accessories for the PC gaming market.',
    'https://upload.wikimedia.org/wikipedia/commons/c/cb/Logo_NZXT.svg'
  ),
  (
    'Thermalright',
    'Thermalright Inc. is a Taiwan-based electronics company which produces cooling products like heat sinks and other components for cooling desktop computers.',
    'https://brightstarcomp.com/cdn/shop/collections/thermalright.png'
  ),
  (
    'Arctic',
    'Arctic GmbH is a German, Swiss-founded manufacturer of computer cooling components, mainly CPU and graphics card coolers, case fans and thermal compound.',
    'https://upload.wikimedia.org/wikipedia/commons/thumb/b/b5/ARCTIC_logo_white.png/960px-ARCTIC_logo_white.png'
  ),
  (
    'Montech',
    'MONTECH Global is a renowned gaming brand that specializes in providing gamers with high-quality PC products at great value.',
    'https://brightstarcomp.com/cdn/shop/collections/montech.png'
  );

INSERT INTO products (name, description, image_url, price, inventory, category_id, manufacturer_id)
  VALUES
  (
    'AMD Ryzen 7 9800X3D 4.7 GHz 8-Core Processor',
    E'The AMD Ryzen 7 9800X3D 8-Core 16-Thread 4.7 GHz (5.2 GHz Max Boost) Socket AM5 Unlocked Desktop Processor delivers breakthrough performance for gamers, creators, and power users. Featuring AMD’s advanced Zen 5 architecture and second-generation 3D V-Cache technology, the AMD Ryzen 7 9800X3D delivers exceptional low latency and faster frame rates in the most demanding games and applications. With a base clock of 4.7 GHz and boost speeds up to 5.2 GHz, this processor delivers rapid multitasking and smooth gameplay. It includes 96MB of L3 cache, 8MB of L2 cache, and 640KB of L1 cache, along with 8 powerful CPU cores and 16 processing threads. Built on TSMC''s 4nm FinFET process, the AMD Ryzen 7 9800X3D provides increased power efficiency and performance. The unlocked multiplier allows overclocking through AMD Precision Boost 2 and Curve Optimizer. Compatible with PCIe 5.0 and DDR5 memory up to 192GB, it supports high-end GPUs and ultra-fast NVMe SSDs for next-gen system builds. Integrated AMD Radeon Graphics provide basic display support, while USB 3.2 Gen 2, NVMe RAID, and USB-C DisplayPort Alternate Mode offer cutting-edge connectivity. Compatible chipsets include A620, X670E, X670, B650E, B650, X870E, X870, B840, and B850. Operating at 120W TDP with a recommended liquid cooler, the AMD Ryzen 7 9800X3D is built for top-tier gaming PCs and high-performance desktops. It supports Windows 11, Windows 10, Ubuntu, and RHEL operating systems. Choose the AMD Ryzen 7 9800X3D 8-Core 16-Thread 4.7 GHz (5.2 GHz Max Boost) Socket AM5 Unlocked Desktop Processor for elite speed, power, and performance.\n\n    - AMD Ryzen 7 9800X3D 8-core 16-thread unlocked desktop processor delivers elite multitasking and gaming performance on the AM5 platform\n    - Boost clock speeds up to 5.2 GHz with Precision Boost 2 technology offer ultra-fast responsiveness for demanding applications and gameplay\n    - 96MB of AMD 3D V-Cache and Zen 5 architecture reduce latency and improve data throughput for smoother, faster computing experiences\n    - Supports PCIe 5.0 and DDR5 memory up to 192GB, enabling next-generation GPU and SSD compatibility for high-speed system builds\n    - Integrated AMD Radeon Graphics deliver reliable display output without needing a dedicated graphics card, great for initial setup or troubleshooting\n    - Unlocked for overclocking with support for Precision Boost Overdrive, Curve Optimizer, and AMD EXPO memory profiles for custom performance tuning\n    - Built on TSMC 4nm FinFET process technology, the Ryzen 7 9800X3D offers improved power efficiency and sustained thermal performance for high-end desktop systems',
    'https://cdna.pcpartpicker.com/static/forever/images/product/7e2d17b7b777f8b56e1b5119aa97be20.1600.jpg',
    464.00,
    32,
    1,
    1
  ),
  (
    'AMD Ryzen 5 4500 3.6 GHz 6-Core Processor',
    E'AMD Ryzen 5 4500 6-Core 12-Thread Unlocked Desktop Processor with Wraith Stealth Cooler\n\n    - 6 cores & 12 threads\n    - 3.6-4.1 GHz CPU Speed\n    - 11MB Total Cache\n    - PCIe 3.0 Ready\n    - Wraith Stealth Cooler Included',
    'https://cdna.pcpartpicker.com/static/forever/images/product/e1f3bf613a5651db6f394c8dd41f0f15.1600.jpg',
    79.97,
    48,
    1,
    1
  ),
  (
    'Intel Core i7-6700K 4 GHz Quad-Core Processor',
    E'With faster, intelligent, multi-core technology that applies processing power where it''s needed most, Intel Core i7 processors deliver an incredible breakthrough in PC performance. You''ll multitask applications faster and unleash incredible digital media creation. And you''ll experience maximum performance for everything you do.\n\n    - Max Turbo Frequency: 4.20 GHz\n    - Memory Types: DDR4-1866/2133, DDR3L-1333/1600 at 1.35V\n    - Graphics Base Frequency: 350 MHz\n    - Graphics Max Dynamic Frequency: 1.15 GHz',
    'https://cdna.pcpartpicker.com/static/forever/images/product/614a9c530cce56d1fafbc5ba97920ab1.1600.jpg',
    205.00,
    24,
    1,
    2
  ),
  (
    'Intel Core i5-3570K 3.4 GHz Quad-Core Processor',
    E'With intelligent performance that accelerates in response to demanding tasks, such as playing games and editing photos, the Intel Core i5 processor moves faster when you do. The Intel Core i5 processor automatically allocates processing power where it''s needed most. Whether you''re creating HD video, composing digital music, editing photos, or playing the coolest PC games - with the Intel Core i5 processor you can multitask with ease and be more productive than ever.\n\n    - Model: Intel Core i5 Processor i5-3570K\n    - Clock Speed: 3.4 GHz\n    - DMI: 5 GT/s\n    - Intel Smart Cache: 6 MB\n    - Lithography: 22 nm',
    'https://m.media-amazon.com/images/I/51wwy3uSBOL.jpg',
    139.00,
    64,
    1,
    2
  ),
  (
    'NVIDIA GeForce RTX 3060 Ti 8 GB Founders Edition Graphics Card',
    E'NVIDIA Geforce RTX 3060 Ti Founders Edition GDDR6 PCI Express 4.0 8GB Graphics Card \n\n    - GeForce RTX 30 Series GPUs deliver ultimate performance for gamers and creators. They''re powered by Ampere, NVIDIA''s 2nd generation RTX architecture, with new RT cores, Tensor cores, and streaming multiprocessors for the most realistic ray-plotted graphics and cutting-edge AI features.\n    - Discover today''s biggest blockbusters like never before with the visual fidelity of real-time ray tracing and the ultimate performance of AI-powered DLSS. RTX It''s on.\n    - NVIDIA DLSS is a revolutionary AI rendering that increases frame rates with uncompromising image quality using dedicated AI processing Tensor cores on Geforce RTX. This gives you the margin of performance to increase settings and resolutions for an amazing visual experience. The AI revolution has arrived in the game.\n    - NVIDIA Reflex delivers the ultimate competitive advantage. The lowest latency. The best responsiveness. Powered by Geforce RTX 30 Series GPUs and NVIDIA G-SYNC monitors. Acquire targets faster, react faster and increase aiming accuracy with a revolutionary suite of technologies to measure and optimize system latency for competitive gaming.\n    - Enhance your creative projects with Geforce RTX 30 Series GPUs. Accelerate AI in the best creative applications. Supported by the NVIDIA Studio platform of dedicated drivers and exclusive tools. Designed to run in record time. Whether it''s rendering complex 3D scenes, editing 8K videos, or live streaming with the best encoding and image quality, Geforce RTX GPUs give you the performance you need to create the best.',
    'https://cdna.pcpartpicker.com/static/forever/images/product/48eea8a717330fc5dd5856b1fae65042.1600.jpg',
    415.24,
    16,
    2,
    3
  ),
  (
    'NVIDIA GeForce RTX 4090 24 GB Founders Edition Graphics Card',
    E'The NVIDIA GeForce RTX 4090 is the ultimate GeForce GPU. It brings an enormous leap in performance, efficiency, and AI-powered graphics. Experience ultra-high performance gaming, incredibly detailed virtual worlds, unprecedented productivity, and new ways to create. It’s powered by the NVIDIA Ada Lovelace architecture and comes with 24 GB of G6X memory to deliver the ultimate experience for gamers and creators.',
    'https://cdna.pcpartpicker.com/static/forever/images/product/07ff8dc03a65e34edc811c97d838af9a.1600.jpg',
    3299.99,
    4,
    2,
    3
  ),
  (
    'Gigabyte Radeon RX 9060 XT 16 GB GAMING OC Graphics Card',
    E'Ahead of its time, ahead of the game are the AORUS Radeon 9000 Series Graphics Cards. Powered by AMD RDNA™ 4 Architecture, the GIGABYTE Radeon RX 9060 XT GAMING OC 16G brings stunning visuals, amazingly fast frame rates, and AI acceleration to games and creative applications along with a staggering 16 GB of GDDR6 memory.\n\n    - Powered by Radeon RX 9060 XT\n    - WINDFORCE Cooling System\n    - Hawk Fan\n    - Server-grade Thermal Conductive Gel\n    - RGB Lighting',
    'https://cdna.pcpartpicker.com/static/forever/images/product/867a636cde1c3c9762b06bde17acd022.1600.jpg',
    459.99,
    8,
    2,
    5
  ),
  (
    'MSI GeForce RTX 5070 Ti 16 GB SHADOW 3X OC Graphics Card',
    E'MSI SHADOW brings a performance-focused design that delivers the gaming experience players want, making it the ideal choice when upgrading or building a gaming rig.\n\n    - NVIDIA GeForce RTX 5070 Ti GPU with Blackwell architecture, 4th gen Ray Tracing Cores, & DLSS 4\n    - 2482 MHz Boost Clock & 16GB of GDDR7 VRAM (28 Gbps) & MSI Center extreme OC (2497 MHz)\n    - 3 x DisplayPort 2.1b & 1 x HDMI 2.1b (4K/480Hz HDR, 8K/120Hz HDR, and Variable refresh Rate)\n    - TORX Fan 5.0 technology & ZERO FROZR (0 RPM) mode\n    - Copper GPU baseplate & precision-engineered square-section contact heat pipes\n    - Large heatsink with aluminium fins\n    - MSI Afterburner OC Supported\n    - Reinforced backplate featuring flow-through design',
    'https://cdna.pcpartpicker.com/static/forever/images/product/7221b486502c1d25055ea2c4178c77c9.1600.jpg',
    989.99,
    12,
    2,
    6
  ),
  (
    'ASRock G41M-GS Micro ATX LGA775 Motherboard',
    E'ASRock G41M-GS Intel Core 2 Extreme/Socket 775/Intel G41/FSB 1333/2DDR2-1066/Intel GMA X4500/GbE/VGA/5.1-CH Micro ATX Motherboard\n\n    - ASRock OC Tuner\n    - Intelligent energy saving\n    - Instant start\n    - ASRock Instant Flash\n    - Hybrid Booster, Continuous CPU Frequency Control, ASRock U-COP, Boot Failure Guard (B.F.G.)',
    'https://m.media-amazon.com/images/I/31iSympYtUL.jpg',
    67.09,
    32,
    3,
    7
  ),
  (
    'Gigabyte B850 AORUS ELITE WIFI7 ATX AM5 Motherboard',
    E'The B850 AORUS ELITE WIFI7 supports AM5 Processors and features unparalleled performance. GIGABYTE B850 motherboards come with upgraded power design, high grade storage standards, and outstanding connectivity that enables you to optimize your performance.\n\n    - AMD Socket AM5: Supports AMD Ryzen 9000 / Ryzen 8000 / Ryzen 7000 Series Processors\n    - DDR5 Compatible: 4*DIMMs\n    - Power Design: 14+2+2\n    - Thermals: VRM and M.2 Thermal Guard\n    - Connectivity: PCIe 5.0, 3x M.2 Slots, USB-C, Sensor Panel Link',
    'https://cdna.pcpartpicker.com/static/forever/images/product/908c821cc581ae98686d8dd6b83148a2.1600.jpg',
    207.95,
    64,
    3,
    5
  ),
  (
    'MSI B550M PRO-VDH WIFI Micro ATX AM4 Motherboard',
    E'Powered by AMD Ryzen AM4 processors, the MSI B550M PRO-VDH WIFI combines stable functionality and high-quality assembly to solve professional workflows. Extended Heatsink Design and Core boost keep critical components operating reliably. PCIe 4.0 slots and M.2 with Shield Frozr provides the latest in device connectivity.\n\n    - Support for 3rd Gen AMD Ryzen processors and future AMD Ryzen processors with BIOS update.Audio ports (Rear): Realtek ALC892/ALC897 Codec\n    - Supports dual channel DDR4 memory up to 128 GB (4400 MHz)\n    - Lightning Fast Game experience: PCIe 4.0, Lightning Gen 4 M.2 with M.2 Shield Frozr, AMD Turbo USB 3.2 GEN 2\n    - Core Boost technology combines optimized power circuit layouts and digital power regulation which allows for precise and steady current delivery to the CPU\n    - AUDIO BOOST rewards your ears with studio grade sound quality for immersive gaming experiences\n    - Premium Thermal Solution: Heatsink thermal pad rated for 7W/mk and PCB with 2oz thickened copper\n    - Flash BIOS Button lets users flash the BIOS even without a CPU or memory',
    'https://cdna.pcpartpicker.com/static/forever/images/product/57b4a5399dc626e9c5786f786aeb94ac.1600.jpg',
    94.00,
    72,
    3,
    6
  ),
  (
    'Asus B650E MAX GAMING WIFI W ATX AM5 Motherboard',
    E'ASUS B650E MAX GAMING WIFI W features an 8+2+1 power design, 6-layer white PCB, DDR5, PCIe 5.0 x16 SafeSlot, PCIe 5.0 M.2, Wi-Fi 6E, 2.5Gb Ethernet, USB 10Gbps, BIOS FlashBack™, Addressable RGB Gen 2 headers, Aura Sync, Q-LED Core, Fan Xpert 2+, Q-Antenna, AEMP, and ASUS 5X PROTECTION III.\n\n    - Ready for Advanced AI PC: Designed for the future of AI computing, with the power and connectivity needed for demanding AI applications\n    - AMD AM5 Socket: Ready for AMD Socket AM5 for AMD Ryzen 9000 & 8000 & 7000 Series Desktop Processors\n    - Enhanced Power Solution: 8+2+1 phase power design, 6-layer PCB, alloy chokes and durable capacitors for stable power delivery\n    - Ultrafast Connectivity: Wi-Fi 6E, PCIe 5.0 x16 slot, PCIe 5.0 M.2 slot, Realtek 2.5Gb Ethernet, rear USB 10Gbps Type-A & Type-C ports, and front USB 5Gbps Type-C support\n    - Comprehensive Cooling: VRM and M.2 heatsinks, PCH heatsink, hybrid fan headers and Fan Xpert 2+\n    - DIY Friendly Design: Pre-mounted I/O shield, BIOS FlashBack, Q-Antenna, Q-LED Core\n    - Unmatched Personalization: Three Addressable RGB Gen 2 headers, all configurable with ASUS-exclusive Aura Sync RGB lighting\n    - CEC Tier II ready',
    'https://cdna.pcpartpicker.com/static/forever/images/product/233f7973b2f73df3b3273091792a871d.1600.jpg',
    149.99,
    96,
    3,
    4
  ),
  (
    'NZXT N9 Z890 ATX LGA1851 Motherboard',
    E'The NZXT N9 Z890 is a high-performance ATX gaming motherboard with an LGA 1851 socket for Intel Core Ultra (Series 2) CPUs. It features a 20+1+1 power phase design, advanced VRM cooling, and PCIe 5.0 for next-gen GPUs. With five M.2 slots, DDR5 support, dual Thunderbolt 4, Wi-Fi 7, and 5GbE, it delivers ultra-fast storage and seamless networking. A full-metal cover ensures a sleek, modern look along with customizable onboard RGB lighting.\n\n    - INTEL LGA 1851 SOCKET— Ready for Intel Core Ultra (Series 2) processors, featuring an RL-ILM design that enhances thermal contact and reduces mounting pressure.\n    - SUPERIOR POWER — 20+1+1 power phase design with 110A Smart Power Stages and an 8-layer, 2-ounce copper PCB ensures stable, overclocking-ready power delivery.\n    - ADVANCED COOLING — VRM heatsink array with fin stack, heat pipe, thermal pads, and dual PWM fans, plus dedicated M.2 heatsinks.\n    - PCIe 5.0 EXPANSION — PCIe 5.0 x16 slot delivers maximum bandwidth for next-gen GPUs, while a PCIe 4.0 slot supports high-speed add-ons like capture cards and sound cards.\n    - HIGH-SPEED STORAGE — One PCIe 5.0 and four PCIe 4.0 M.2 slots provide ultra-fast storage speeds for minimal load times and maximum efficiency.\n    - DDR5 MEMORY — Four dual-channel DIMM slots support DDR5 RAM speeds of 8000+ MT/s, delivering faster multitasking and improved system responsiveness.\n    - NEXT-GEN CONNECTIVITY — Thunderbolt 4, Wi-Fi 7 (320 MHz), and 5GbE deliver blazing-fast data transfers and ultra-low latency networking.\n    - SLEEK & STYLISH — A premium full-metal cover conceals the PCB for a clean, modern aesthetic, enhanced by onboard customizable RGB lighting.',
    'https://cdna.pcpartpicker.com/static/forever/images/product/4bf69334b169857d57dc6c7ffca4e2d1.1600.jpg',
    229.99,
    36,
    3,
    13
  ),
  (
    'Corsair Vengeance RGB 32 GB (2 x 16 GB) DDR5-6000 CL36 Memory',
    E'CORSAIR VENGEANCE RGB DDR5 memory delivers DDR5 performance, higher frequencies, and greater capacities optimized for Intel® motherboards while lighting up your PC with dynamic, individually addressable ten-zone RGB lighting. Tightly screened high-frequency memory chips enable faster processing, rendering, and buffering than ever, with onboard voltage regulation for easy, finely controlled overclocking. Take control with CORSAIR iCUE software and enable RGB lighting customization, real-time frequency monitoring, onboard voltage regulation, and Intel XMP 3.0 profile customization. A custom PCB provides superb signal quality for high performance and stability on the latest Intel DDR5 motherboards. For cutting-edge DDR5 performance with mesmerizing RGB lighting, VENGEANCE RGB DDR5 lights the way.\n\n    - Dynamic Ten-Zone RGB Lighting: Illuminate your system with ten individually addressable, ultra-bright RGB LEDs per module, encased in a panoramic light bar for vivid RGB lighting from any viewing angle.\n    - Onboard Voltage Regulation: Enables easier, more finely-tuned, and more stable overclocking through CORSAIR iCUE software than previous generation motherboard control.\n    - Custom Intel XMP 3.0 Profiles: Customize and save your own XMP profiles via iCUE to tailor performance by app or task for greater efficiency.\n    - Create and Customize: Choose from dozens of preset lighting profiles, or create your own in iCUE.\n    - Maximum Bandwidth and Tight Response Times: Optimized for peak performance on the latest Intel DDR5 motherboards.',
    'https://cdna.pcpartpicker.com/static/forever/images/product/5cdd0dfcd25374317a12808fa7f63c19.1600.jpg',
    439.99,
    64,
    4,
    8
  ),
  (
    'Crucial Pro 64 GB (2 x 32 GB) DDR5-6000 CL40 Memory',
    E'Push performance to the next level with the blazing speed and massive bandwidth of Crucial DDR5 Pro OC Gaming Memory. With support for next-gen multi-core CPUs and the “sweet spot” speed of up to 6,000MT/s, our gaming memory harnesses the power of low latency so you can beat the clock and focus on outplaying your opponent instead of worrying about performance bottlenecks. This powerful, flexible memory supports next-gen multi-core CPUs and stable overclocking with Intel XMP 3.0 and AMD EXPO. Available in black or white in 16 or 32GB densities with a unique, origami-inspired aluminum heat spreader for a winning aesthetic. Unlock a new world of gaming performance with Crucial DDR5 Pro Gaming Memory.\n\n    - Unstoppable speeds up to 6,000MT/s for gamers\n\n      Crucial DDR5 Pro OC Gaming Memory makes for a smoother gaming experience that’s ideal for AAA games. Every millisecond gained in fast-paced gameplay means the difference between winning and losing, so seize the advantage with 25% lower latency for higher frame rates per second.\n\n    - Cool gaming look and feel\n\n      Our DDR5 Pro OC Gaming Memory features an aluminum heat spreader available in black or white with a unique, origami-based design that is both cool to the touch and an aesthetic win for any rig.\n\n    - Engineered with quality and reliability\n\n      Crucial connects millions of customers to the innovative technology Micron has been perfecting for over 40 decades. Micron delivers cutting-edge engineering and superior component and module-level testing for all Crucial DRAM products to ensure the highest quality.\n\n    - Flexible compatibility\n\n      Keep your options open by starting with Crucial DDR5 Pro OC Gaming Memory. This powerful, high-performance memory supports next-gen multi-core CPUs and stable overclocking10 with Intel XMP 3.0 and AMD EXPO.',
    'https://cdna.pcpartpicker.com/static/forever/images/product/6413315da5021e076fbde0c975e2d5c3.1600.jpg',
    629.99,
    48,
    4,
    9
  ),
  (
    'Crucial Pro Overclocking 32 GB (2 x 16 GB) DDR5-6000 CL36 Memory',
    E'Push performance to the next level with the blazing speed and massive bandwidth of Crucial DDR5 Pro Memory: Overclocking Edition. With support for next-gen multi-core CPUs and the “sweet spot” speed of 6,000MT/s, our overclocking memory harnesses the power of low latency so you can beat the clock and focus on outplaying your opponent instead of worrying about performance bottlenecks. With Intel XMP 3.0 and AMD EXPO support on every module, you can also eliminate compatibility issues and have the flexibility to build your rig your way. Available in a 16GB density with a unique, origami-inspired aluminum heat spreader for a winning aesthetic. Unlock a new world of gaming performance with Crucial DDR5 Pro Memory: Overclocking Edition.\n\n    - Cool look and feel\n\n      Our overclocking DDR5 Pro memory features an aluminum heat spreader with a unique, origami-based design that is both cool to the touch and an aesthetic win for any rig.\n\n    - Accelerated performance for more wins\n\n      Since every millisecond gained in fast-paced gameplay means the difference between winning and losing, seize the advantage with 25% lower latency for higher frame rates per second.\n\n    - Intel and AMD compatible\n\n      Crucial DDR5 Pro Memory for overclocking is compatible with Intel Core 12-14th Gen and AMD Ryzen 7000 series and higher desktop CPUs.\n\n    - Flexibility is our flex\n\n      By supporting both Intel XMP 3.0 and AMD EXPO on the same module, Crucial offers you ultimate flexibility with your build and a tactical advantage. Keep your options open by starting with Crucial DDR5 Pro for overclocking.\n\n    - Micron quality and reliability\n\n      With 45 years of memory expertise, Micron delivers cutting-edge engineering and superior component and module-level testing for all Crucial DRAM products.',
    'https://cdna.pcpartpicker.com/static/forever/images/product/9fdbfba897aab27f8669458508239fe1.1600.jpg',
    349.99,
    72,
    4,
    9
  ),
  (
    'Corsair Vengeance LPX 16 GB (2 x 8 GB) DDR4-3200 CL16 Memory',
    E'CORSAIR VENGEANCE RGB DDR5 memory delivers DDR5 performance, higher frequencies, and greater capacities optimized for Intel® motherboards while lighting up your PC with dynamic, individually addressable ten-zone RGB lighting. Tightly screened high-frequency memory chips enable faster processing, rendering, and buffering than ever, with onboard voltage regulation for easy, finely controlled overclocking. Take control with CORSAIR iCUE software and enable RGB lighting customization, real-time frequency monitoring, onboard voltage regulation, and Intel XMP 3.0 profile customization. A custom PCB provides superb signal quality for high performance and stability on the latest Intel DDR5 motherboards. For cutting-edge DDR5 performance with mesmerizing RGB lighting, VENGEANCE RGB DDR5 lights the way.\n\n    - Welcome to the Cutting-Edge of Performance: Push the limits of your system like never before with CORSAIR DDR5 memory, unlocking even faster frequencies, greater capacities, and higher CPU processing.\n    - Dynamic Ten-Zone RGB Lighting: Illuminate your system with ten individually addressable, ultra-bright RGB LEDs per module, encased in a panoramic light bar for vivid RGB lighting from any viewing angle.\n    - Onboard Voltage Regulation: Enables easier, more finely-tuned, and more stable overclocking through CORSAIR iCUE software than previous generation motherboard control.\n    - Custom Intel XMP 3.0 Profiles: Customize and save your own XMP profiles via iCUE to tailor performance by app or task for greater efficiency.\n    - Create and Customize: Choose from dozens of preset lighting profiles, or create your own in iCUE.',
    'https://cdna.pcpartpicker.com/static/forever/images/product/fee3ba4d684ea643cc72a1c38f0dbc2f.1600.jpg',
    259.99,
    56,
    4,
    8
  ),
  (
    'Samsung 990 Pro 2 TB M.2-2280 PCIe 4.0 X4 NVME Solid State Drive',
    E'Reach max performance of PCIe® 4.0*. Experience longer-lasting, opponent blasting speed. The in-house controller''s smart heat control delivers our best power efficiency while maintaining ferocious performance that always keeps you at the top of your game. *PCIe 4.0’s best theoretical sequential read is 8000 MB/s - 990 PRO reaches 7450 MB/s as of Q3, 2022. **Source: 2003-2022 OMDIA data: NAND suppliers'' revenue market share. ***Sequential and random write performance was measured with Intelligent Turbo Write technology being activated. Intelligent Turbo Write operates only within a specific data transfer size. Performance may vary depending on SSD’s firmware, system hardware & configuration and other factors. For detailed information, please contact your local service center. 990 PRO reaches 7,450 MB/s based on test system configuration: AMD Ryzen 7 5800X 8-Core Processor CPU@3.80GHz, DDR4 3600MHz 16GBx2 (PC4-25600 Overclock), OS - Windows 10 Pro 64bit, Chipset - ASRock-X570 Taichi. To maximize the performance of the 990 PRO, please check whether your system supports PCIe 4.0 at the Intel or AMD website. ****980 PRO Sequential Read/Write - 1,129/877 MB/Watt, 990 PRO Sequential Read/Write - 1380/1319 MB/Watt based on test result of 1TB capacity model.\n\n    - MEET THE NEXT GEN: Consider this a cheat code; Our Samsung 990 PRO Gen4 SSD helps you reach near max performance with lightning-fast speeds; Whether you’re a hardcore gamer or a tech guru, you’ll get power efficiency built for the final boss\n    - REACH THE NEXT LEVEL: Gen4 steps up with faster transfer speeds and high-performance bandwidth; With a more than 55% improvement in random performance compared to 980 PRO, it’s here for heavy computing and faster loading\n    - THE FASTEST SSD FROM THE WORLD''S FLASH MEMORY BRAND: The speed you need for any occasion; With read and write speeds up to 7450/6900 MB/s you’ll reach near max performance of PCIe 4.0 powering through for any use\n    - PLAY WITHOUT LIMITS: Give yourself some space with storage capacities from 1TB to 4TB; Sync all your saves and reign supreme in gaming, video editing, data analysis and more\n    - IT’S A POWER MOVE: Save the power for your performance; Get power efficiency all while experiencing up to 50% improved performance per watt over the 980 PRO; It makes every move more effective with less consumption',
    'https://cdna.pcpartpicker.com/static/forever/images/product/4cdbd04a2d7c19789dd2bdc072b4a506.1600.jpg',
    629.50,
    16,
    4,
    10
  ),
  (
    'Samsung 990 EVO Plus 2 TB M.2-2280 PCIe 5.0 X2 NVME Solid State Drive',
    E'With faster read/write speeds of up to 7,250/6,300 MB/s*, larger storage capacity of up to 4TB with TurboWrite 2.0 and 73% ** greater power efficiency compared with the 990 EVO, the 990 EVO Plus makes large editing, file transfer or gaming tasks go smoother and faster. It’s the perfect productivity boost helping you tackle a busy day full of work (or play).\n\n    - Read/Write Speeds up to 7,250/6,300 MB/s\n\n      The 990 EVO Plus features the latest NAND memory, boosting sequential speeds up to 7,250/6,300MB/s*. With a read speed up to 45% faster than the 990 EVO and a similar write speed to our PRO series, allowing huge file transfers to be completed faster than ever.\n\n    - Up to 4TB Capacity\n\n      Harness the full power of your drive with our first ever 4TB DRAMless SSD, featuring the enhanced large file performance of Intelligent TurboWrite 2.0. With a larger TurboWrite region and double the capacity of the 990 EVO, the 990 EVO Plus is the perfect upgrade for heavier tasks that require smooth and faster performance. Whether it’s heavy video editing, complex animations or game development, this SSD delivers the boost you need.\n\n    - Power Efficiency & Thermal Control\n\n      Keep your cool as you work or play with no worries about overheating or battery life. Featuring an efficiency boosting nickel coated controller that increases MB/s per Watt by 73% ¹, the 990 EVO PLUS achieves the same power level and thermal control as the 990 EVO with 16% less power consumption.\n\n    - PCIe 4.0 and Gen 5.0\n\n      Optimized to support the latest technology for SSDs 990 EVO Plus is compatible with PCIe 4.0 x4 and PCIe 5.0 x2. This means you get more bandwidth and higher data processing and performance. Overall, it does more to support smooth storage with less power consumption.\n\n    - Always Up to Date via Magician Software\n\n      It’s not hocus pocus. Your 990 EVO Plus SSD performs like new with the always up to date Magician Software. Stay up to speed with the latest firmware updates, extra encryption and continual monitoring of your drive health it works like a charm.\n\n    ¹ The nickel coated controller increases MB/s per Watt by 73%, achieving the same power level and thermal control with less power consumption.\n\n    What''s Included\n\n    - SSD\n    - User manual',
    'https://cdna.pcpartpicker.com/static/forever/images/product/e04f7c7b9bb44e66f4518b2d99d5798d.1600.jpg',
    499.99,
    12,
    5,
    10
  ),
  (
    'Seagate Barracuda Compute 2 TB 3.5" 7200 RPM Internal Hard Drive',
    E'Under the trusted and reliable banner of Seagate, the BarraCuda 2TB 3.5" Hard Drive offers unparalleled performance and versatility for all your computing needs. With over two decades of industry-leading excellence, the BarraCuda family has consistently delivered top-tier storage solutions for the hard drive industry. This 2TB BarraCuda hard drive, with a SATA 6Gb/s interface, optimizes burst performance, ensuring rapid data transfer and smooth operation. It''s not just about speed, though. The advanced power modes of this hard drive help conserve energy without compromising on performance, making it an eco-friendly choice for your computing needs.\n\n    The BarraCuda 2TB 3.5" Hard Drive also prioritizes data security. Seagate Secure models offer Self-Encrypting Drive (SED) hardware-based data security and an Instant Secure Erase feature for safe, quick, and easy drive retirement. These features meet NIST 800-88 media sanitization specifications and support the Trusted Computer Group (TCG) Opal standard, ensuring your data is always protected. Whether you''re upgrading your desktop, home server, or entry-level direct-attached storage devices (DAS), the BarraCuda 2TB 3.5" Hard Drive is a versatile and dependable choice. Its compact form factor offers big capacity, making system upgrades simple and efficient.\n\n    The BarraCuda family also features Multi-Tier Caching Technology (MTC), which boosts your PC''s performance to new levels, allowing you to load applications and files faster than ever before. This technology enhances read and write performance by optimizing data flow with intelligent layers of NAND Flash, DRAM, and media cache technologies. For over 40 years, Seagate has dominated the data storage industry, understanding and meeting unique data storage challenges. The BarraCuda 2TB 3.5" Hard Drive is a testament to this legacy, offering a mix of capacity and price point options to suit any budget.\n\n    With its proven reliability and innovation, the BarraCuda hard drive is here to stay, offering you a positive hard drive experience for years to come.',
    'https://cdna.pcpartpicker.com/static/forever/images/product/c7b5b7dacbecdcdd0e073b761193eef6.1600.jpg',
    89.99,
    24,
    5,
    11
  ),
  (
    'Western Digital WD_Black SN850X 1 TB M.2-2280 PCIe 4.0 X4 NVME Solid State Drive',
    E'Crush load times and slash throttling, lagging, and texture pop-ins with the WD_BLACK SN850X NVMe SSD. Available in capacities of 1TB up to 8TB, this gaming drive is built for top-tier performance. With 7,300MB/s speeds (1TB - 4TB models) and a heatsink option to maintain performance, you can enjoy your favorite games without worrying about lag. Plus, the downloadable SANDISK Dashboard (Windows only) can automatically turn on Game Mode 2.0 features. The WD_BLACK SN850X NVMe SSD delivers a smooth, fast experience —and the innovations that let you compete at your absolute peak. POWERED BY SANDISK.\n\n    - TRANFORM YOUR PC: Insane speeds up to 7,300MB/s (1TB - 4TB models) deliver top-tier performance with ridiculously short load times for your gaming PC or workstation — for the elite experience you’ve been waiting for.\n    - MORE ROOM FOR MORE GAMES: Capacities up to 8TB built with SANDISK TLC 3D NAND, means you get to keep more games at the ready — and get into the action even faster.\n    - HEATSINK FOR THE WIN: The WD_BLACK SN850X NVMe SSD 1TB and 2TB drives have an optional heatsink version that not only looks awesome but also helps your rig maintain peak performance through the most intense gaming sessions.\n    - DO MORE WITH WD_BLACK DASHBOARD: The downloadable WD_BLACK Dashboard (Windows only) monitors your drive’s health, lets you customize your RGB lighting, and, exclusively on the SN850X SSD, enables Game Mode 2.0 to transform your gaming experience.\n    - FUTURE FORWARD FREATURES: The WD_BLACK SN850X SSD boasts a powerful suite of features, including Predictive Loading, Overhead Balancing, and Adaptive Thermal Management (ATM).\n    - POWERED BY SANDISK: The WD_BLACK, WD Blue, and WD Green flash products are manufactured by Sandisk Technologies, Inc. or its affiliates and distributed under license from Western Digital Corporation.',
    'https://cdna.pcpartpicker.com/static/forever/images/product/8e6dbae8a0f3c6572216c8758ce5a0b5.1600.jpg',
    394.00,
    20,
    5,
    12
  ),
  (
    'Western Digital Caviar Blue 1 TB 3.5" 7200 RPM Internal Hard Drive',
    E'WD Blue internal hard drives deliver reliability for office and web applications. They are ideal for use as primary drives in desktop PCs and for office applications. With a range of capacities and cache sizes, there’s a WD Blue internal hard drive that’s just right for you.\n\n    - The recording head never touches the disk media, ensuring significantly less wear to the recording head and media as well as better drive protection in transit.\n    - State-of-the-art seeking algorithms and advanced power management features ensure low power consumption \n    - We perform tests on hundreds of systems and a multitude of platforms in our FIT Lab to give our customers confidence that our drives will work in their systems.\n    - Seamlessly migrate your current system to your new Western Digital drive using Acronis® True Image™ WD Edition software, available as a free download on the Western Digital Support site. This software enables you to copy all your data to a new drive so you don''t have to reinstall your operating system to get all the benefits of a new drive.',
    'https://cdna.pcpartpicker.com/static/forever/images/product/daf819b70eccf7fec275bd65e3fe2b6a.1600.jpg',
    109.99,
    16,
    5,
    12
  ),
  (
    'Thermalright Peerless Assassin 120 SE 66.17 CFM CPU Cooler',
    E'- [Product specification] Thermalright PA120 SE; CPU Cooler dimensions: 125(L)x135(W)x155(H)mm (4.92x5.31x6.1 inch); heat sink material: aluminum, CPU cooler is equipped with metal fasteners of Intel & AMD platform to achieve better installation, double tower cooling is stronger（(Note:Please check your case and motherboard for compatibility with this size cooler.）\n    - [2 PWM Fans] TL-C12C; Standard size PWM fan:120x120x25mm (4.72x4.72x0.98 inches); fan speed (RPM):1550rpm±10%; power port: 4pin; Voltage:12V; Air flow:66.17CFM(MAX); Noise Level≤25.6dB(A), leave room for memory-chip(RAM), so that installation of ice cooler cpu is unrestricted\n    - [AGHP technique] 6×6mm heat pipes apply AGHP technique, Solve the Inverse gravity effect caused by vertical / horizontal orientation, 6 pure copper sintered heat pipes & PWM fan & Pure copper base&Full electroplating reflow welding process, When CPU cooler works, match with pwm fans, aim to extreme CPU cooling performance\n    - [Compatibility] The CPU cooler Socket supports: Intel:115X/1200/1700/17XX AMD:AM4;AM5; For different CPU socket platforms, corresponding mounting plate or fastener parts are provided（Note: Toinstall the AMD platform, you need to use the original motherboard''s built-in backplanefor installation, which is not included with this product)',
    'https://m.media-amazon.com/images/I/41hFTmi5aUL.jpg',
    34.90,
    64,
    6,
    14
  ),
  (
    'ARCTIC Liquid Freezer III Pro 360 77 CFM Liquid CPU Cooler',
    E'- CONTACT FRAME FOR INTEL LGA1851 | LGA1700: Optimized contact pressure distribution for longer CPU life and better heat dissipation\n    - ARCTIC''s P12 PRO FAN: More power at any speed - more powerful and quieter than the P12, especially at low speeds. Higher maximum speed for optimal cooling performance under high load\n    - NATIVE OFFSET MOUNTING FOR INTEL AND AMD: Shifting the cold plate center towards the CPU hotspot ensures more efficient heat transfer\n    - INTEGRATED VRM FAN: PWM-controlled fan that lowers the temperature of the voltage converters and thus ensures reliable performance\n    - INTEGRATED CABLE MANAGEMENT: The PWM cables of the radiator fans are integrated in the sheathing of the hoses so that only a single visible cable is connected to the motherboard',
    'https://cdna.pcpartpicker.com/static/forever/images/product/a0b2a92bb4ec2c95b5e492c9513b2c0b.1600.jpg',
    89.99,
    48,
    6,
    15
  ),
  (
    'Corsair NAUTILUS 360 RS ARGB 74.37 CFM Liquid CPU Cooler',
    E'The CORSAIR NAUTILUS RS ARGB Liquid CPU Cooler showcases CORSAIR''s excellence in engineering and design, offering efficient, low-noise cooling with straightforward connectivity – no controller required, just plug directly into your motherboard. Its slightly convex cold plate with pre-applied thermal paste ensures superior thermal transfer, while RS120 ARGB fans maintain low temperatures for maximum CPU performance. Eight RGB LEDs on the pump head and each fan light up your system with easy motherboard control. Simplify your build with easy, daisy-chained connections and precise cooling control via a 4-pin PWM fan header. For more advanced control, an optional iCUE controller (sold separately) can be used. Supporting a wide range of Intel® and AMD® CPU sockets, including LGA 1851, the NAUTILUS RS offers broad system compatibility.\n\n    - Simple, High-Performance All-in-One CPU Cooling: Renowned CORSAIR engineering delivers strong, low-noise cooling that helps your CPU reach its full potential\n    - Efficient, Low-Noise Pump: Keeps your coolant circulating at a high flow rate while generating a whisper-quiet 20 dBA\n    - Convex Cold Plate with Pre-Applied Thermal Paste: The slightly convex shape ensures maximum contact with your CPU’s integrated heat spreader, with thermal paste applied in an optimised pattern to speed up installation\n    - RS120 ARGB Fans: RS ARGB fans create strong airflow and high static pressure, with easy ARGB control via a compatible motherboard. CORSAIR AirGuide technology and Magnetic Dome bearings ensure great cooling performance and low noise\n    - Easy Daisy-Chained Connections: Reduce the wiring in your system by daisy-chaining your RS ARGB fans and connecting them to just one 4-pin PWM fan header and one +5V ARGB header\n    - Compatible with Intel LGA 1851, LGA 1700, and AMD AM5, AM4.',
    'https://cdna.pcpartpicker.com/static/forever/images/product/3dfb3eca3bd8bf176490b7955ae6345c.1600.jpg',
    99.99,
    36,
    6,
    8
  ),
  (
    'Thermalright Aqua Elite V3 66.17 CFM Liquid CPU Cooler',
    E'- 【Better Cooling】 The cooler adopts the fourth generation pump head + 360 cold row size black aluminium fin heat sink plate + protective preparation mesh water pipe + standard configuration 120mm ARGB fan, to create a low vibration, high heat dissipation, low evaporation, high life span of the one-piece water-cooled cooler area unit.\n    - 【Unique Pump Head】 The octagonal shaped cold pump head adopts the exclusive frame of the 4th generation water pump, the swirling rectangle design and the ARGB halo under the logo luminous marking creates a colourful visual experience, and the life of the cold pump head is up to 40,000 hours with a rotation speed of up to 3,300 RPM ± 10%, which ensures that the CPU is provided with excellent heat dissipation for a long period of time\n    - 【Excellent LED Lighting Effect】Fan and water-cooling header ARGB sync with 5V 3pin on the motherboard to achieve light sync, 1600W colour soft light effect, efficient cooling while providing rich light effect, support light effect series and motherboard sync to avoid insufficient light interface.\n    - 【Fan Parameters】Equipped with 3 fans TL-C12B-S V2 fan, Speed:1500RPM±10%, size: 120*120*25mm, noise≤23dBA, power supply interface: 4PIN PWM, light interface: 5V/3PIN ARGB, airflow: 66.17CFM(MAX), with PWM and ARGB function, can automatically adjust the speed according to the CPU temperature, provide strong airflow and lower noise, ARGB light colour can be manually adjusted. With PWM function, the speed can be adjusted automatically according to the CPU temperature, providing strong airflow.\n    - 【Convenient Installation】 AIO cooler compatibility, support AMD & Intel slots, support AMD: AM4/AM5, Intel: lga1150/1151/1155/1156/1200/2011/2066/1700, comes with accessories that can be installed on the corresponding platforms, the installation is simple, can be installed according to the instructions and tutorials.',
    'https://m.media-amazon.com/images/I/318f4Q17BeL.jpg',
    54.90,
    56,
    6,
    14
  ),
  (
    'MSI MAG A750GL PCIE5 750 W 80+ Gold Certified Fully Modular ATX Power Supply',
    E'MSI MAG A750GL PCIE 5 Gaming Power Supply\n\n    - Full Modular\n    - 80 PLUS Gold Certified 750W\n    - Compact Size\n    - ATX PSU',
    'https://cdna.pcpartpicker.com/static/forever/images/product/d8f4d13ba49891eb3929bdddc3d87b4b.1600.jpg',
    94.99,
    64,
    7,
    6
  ),
  (
    'Montech CENTURY II 850 W 80+ Gold Certified Fully Modular ATX Power Supply',
    E'High-End ATX Gaming Power Supply\n\n    - 80 Plus Gold & Cybenetics Platinum\n    - Fully Modular\n    - ATX 3.1 & PCIe 5.1\n    - Ready with 12V-2x6 Cable',
    'https://m.media-amazon.com/images/I/41ehLaPDbXL.jpg',
    89.90,
    24,
    7,
    16
  ),
  (
    'Corsair RM850e (2025) 850 W Fully Modular ATX Power Supply',
    E'CORSAIR RMe Series Fully Modular Low-Noise Power Supplies provide quiet, reliable power with Cybenetics Gold efficiency to your PC. The modular cables make PC builds easy, as you connect only the cables your system requires. With ATX 3.1 and PCIe 5.1 compliance with inclusion of native 12V-2x6 connnector and cable, and an array of PCIe 8-pin power connectors, RMe PSUs have the connections needed to power today’s demanding PC hardware. Industrial-grade, 105°C-rated capacitors deliver superb electrical performance, backed by a seven-year warranty. With a 140mm-long casing that works with nearly any modern case, the CORSAIR RMe Series is steady power for your system. Box Contents 1x 24-pin ATX (24-pin) Connector Cable 2x 8-pin ATX 12V/EPS12V (4+4-pin) Connector Cables 1x 8-pin PCIe (6+2-pin) Connector Cable 1x 600W 12V-2x6 (12+4-pin) Connector Cable 1x 12V-2x6 (12+4-pin) to dual 8-pin PCIe (6+2-pin) Cable 6x SATA Connectors 2x PATA Connectors.\n\n    - Fully Modular PSU: Reliable and efficient, low-noise power supply with fully modular cabling, so you only have to connect the cables your system build needs.\n    - Intel ATX 3.1 Certified: Compliant with the ATX 3.1 power standard, supporting PCIe 5.1 platform withstands 2x transient power excursions from the GPU.\n    - Keeps Quiet: A 120mm rifle bearing fan with a specially calculated fan curve keeps fan noise down, even when operating at full load.\n    - 105°C-Rated Capacitors: Delivers steady, reliable power and dependable electrical performance.\n    - Modern Standby Compatible: Extremely fast wake-from-sleep times and better low-load efficiency.',
    'https://cdna.pcpartpicker.com/static/forever/images/product/3fa3c80c1defc487364f6bdaf2670b1e.1600.jpg',
    124.98,
    32,
    7,
    8
  ),
  (
    'Montech XR ATX Mid Tower Case',
    E'Experience the sophisticated appeal of mature wood grain I/O interface, available in sleek black or pristine white finishes. This design seamlessly blends nature''s charm into your workspace, offering a stylish and natural aesthetic while providing easy access to essential ports. This upgrade adds a touch of elegance to your setup, making it both beautiful and practical. Don''t let its small mid-tower size fool you. XR redefines compatibility standards. With its ability to support a 360mm radiator at the top, it delivers an unmatched experience, blending compactness with unparalleled performance. XR is the epitome of versatility, supporting high-end GPUs, including the formidable 40 series, catering to the needs of serious gamers and professionals alike. Its compact size belies its exceptional compatibility, enabling you to craft a high-performance system tailored to your gaming and computing aspirations without sacrificing space. Elevate your cooling game with XR''s arsenal of 3 pre-installed ARGB fans, each boasting a maximum speed of 1500 RPM. Strategically placed, these fans include 2 reverse-blade variants on the side and 1 regular-blade fan at the rear, guaranteeing optimal airflow throughout the case. But that''s not all—XR supports a total of 9 fans, granting users the freedom to amplify cooling performance as desired. With this robust cooling solution, your system stays effortlessly cool and stable, even during intense gaming sessions. Our top-notch filtration system covers every angle of XR—top, bottom, and side panels. These filters are designed to ensure impeccable cleanliness by trapping dust and debris, while also optimizing heat dissipation channels for peak performance. This comprehensive approach to filtration ensures that your components remain clean and efficient, prolonging their lifespan and maintaining optimal performance.\n\n    - Experience mature wood grain design I/O interface, seamlessly blending nature''s charm into your workspace while providing easy access to essential ports for an elegant upgrade.\n    - Accommodates a 360mm radiator at the top and supports high-end GPUs like the 40 series.\n    - Despite its compact size, XR boasts exceptional compatibility, ensuring it meets all your high-performance gaming needs.\n    - Equipped with 3 pre-installed ARGB fans, with a maximum speed of 1500 RPM—2 reverse-blade fans on the side and 1 regular-blade fan at the rear. Supports up to 9 fans in total, providing users with optimal cooling performance.\n    - Top-notch filters cover every angle—top, bottom, and side panels—ensuring impeccable cleanliness and optimal heat dissipation for peak performance.',
    'https://cdna.pcpartpicker.com/static/forever/images/product/dfa4f5783baf38a029b75e60cb883d12.1600.jpg',
    69.90,
    36,
    8,
    16
  ),
  (
    'NZXT H5 Flow (2024) ATX Mid Tower Case',
    E'The H5 Flow CC-H52FB-01 boosts airflow and GPU cooling with its perforated PSU shroud, mesh panels, and large radiator support—all in a compact mid-tower form factor.\n\n    - EXCEPTIONAL GPU COOLING-The PSU shroud is perforated on the side and bottom, enabling optimal air intake from two 120mm fans (not included).\n    - LARGE RADIATOR SUPPORT-Supports up to a 360mm radiator in front and a 240mm radiator up top for powerful liquid cooling potential.\n    - HIGH-PERFORMANCE AIRFLOW-Ultra-fine mesh on the top, front, and side panels creates maximum airflow and filters dust.\n    - PRE-INSTALLED FANS-Equipped with two 120mm Quiet Airflow fans—one in front, one in rear—for solid out-of-the-box performance.\n    - SEAMLESS CABLE MANAGEMENT-Effortlessly route and conceal cables using the wide channels, hooks, and straps.',
    'https://cdna.pcpartpicker.com/static/forever/images/product/640e44d6b2b0264413b089545b628d0a.1600.jpg',
    84.99,
    24,
    8,
    13
  ),
  (
    'Corsair FRAME 4000D RS ARGB ATX Mid Tower Case',
    E'Free yourself from the constraints of traditional PC building with the CORSAIR FRAME 4000D RS ARGB, featuring the innovative FRAME Modular Case System to perfectly customize your build. Includes 3x CORSAIR RS ARGB PWM Fans with daisy-chainable 4-pin connectors, eight LEDs per fan, and +5V ARGB motherboard control. The InfiniRail Mounting System simplifies fan installation, supporting dual 360mm radiators and a 3D Y-Pattern Airflow front panel for optimal cooling. The increased width and length ensure compatibility with powerful graphics cards and cooling options, with support for reverse connection motherboards. We provide the frame. You create the art.\n\n    - FRAME Modular Case System – The revolutionary FRAME system gives new meaning to the word customization. Want to upgrade the motherboard tray to billet aluminum? Want to swap out your front I/O panel for more USB ports? Now you can. A case that can change and grow with your needs (or just your mood). The options are nearly limitless\n    - 3x CORSAIR RS ARGB PWM Fans – High-performance fans pre-installed in the front of case. Support daisy-chainable 4-pin PWM connections and Zero RPM mode for near-silent operation at low loads. Each Fan has eight LEDs and easily controllable with your motherboard’s +5V ARGB connector\n    - CORSAIR InfiniRail Fan Mounting System – This steel multi-point mounting system offers unmatched flexibility in front and roof fan configuration. Simply slide the rail to mount fans up to 200mm (140mm in the roof) wherever you like, ensuring targeted airflow\n    - Clean Lines or Turbo Cooled – The internal side panel near the motherboard tray can be used as a cable cover for clean cable management, or you can remove it and mount fans to the side for increased cooling potential\n    - 3D Y-Pattern Airflow Panel – Optimized for high airflow and minimal restriction, the steel front panel is perforated in three dimensions with a Y-pattern that provides a low-obstruction path for cool air',
    'https://cdna.pcpartpicker.com/static/forever/images/product/b92de105986e31796925b0c95a335fa0.1600.jpg',
    89.99,
    48,
    8,
    8
  );

COMMIT;
