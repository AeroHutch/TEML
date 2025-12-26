/**
 * EXTERNAL DESKTOP ENVIRONMENT
 * Command: desktop
 */

// 1. Setup Environment Visuals
// We access the gui object provided by the kernel to set a wallpaper
const wallpaper = "https://images.unsplash.com/photo-1464822759023-fed622ff2c3b";
const guiLayer = document.getElementById('gui-layer');
guiLayer.style.background = `url('${wallpaper}') center/cover no-repeat`;
guiLayer.style.transition = "background 0.5s ease-in-out";

// 2. Clear GUI Layer to prevent overlapping environments
gui.clear = () => { guiLayer.innerHTML = ''; };
gui.clear();

// 3. Define Desktop Layout
const desktopContent = `
    <div style="display: grid; grid-template-columns: repeat(3, 1fr); gap: 25px; padding: 20px; text-align: center; font-family: 'Segoe UI', sans-serif; color: white; text-shadow: 2px 2px 4px rgba(0,0,0,0.8);">
        
        <div onclick="execute('ls')" style="cursor:pointer; transition: transform 0.2s;" onmouseover="this.style.transform='scale(1.1)'" onmouseout="this.style.transform='scale(1)'">
            <div style="font-size: 40px;">📂</div>
            <div style="font-size: 13px; font-weight: bold; margin-top: 5px;">File Explorer</div>
        </div>

        <div onclick="execute('neofetch')" style="cursor:pointer; transition: transform 0.2s;" onmouseover="this.style.transform='scale(1.1)'" onmouseout="this.style.transform='scale(1)'">
            <div style="font-size: 40px;">🖥️</div>
            <div style="font-size: 13px; font-weight: bold; margin-top: 5px;">System Info</div>
        </div>

        <div onclick="execute('ls --vars')" style="cursor:pointer; transition: transform 0.2s;" onmouseover="this.style.transform='scale(1.1)'" onmouseout="this.style.transform='scale(1)'">
            <div style="font-size: 40px;">🔧</div>
            <div style="font-size: 13px; font-weight: bold; margin-top: 5px;">Registry</div>
        </div>

    </div>
    
    <div style="position: absolute; bottom: 10px; right: 10px; font-size: 10px; color: rgba(255,255,255,0.5);">
        TEML GUI ENGINE v14.1
    </div>
`;

// 4. Spawn the Desktop Window
// Using the kernel's createWindow function 
gui.createWindow("User Workspace", desktopContent, 50, 50, 400, 300);

// 5. Notify the Terminal
print("Desktop environment successfully initialized.", "sys");
