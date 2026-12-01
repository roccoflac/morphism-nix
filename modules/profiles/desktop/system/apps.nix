{ pkgs, ... }:

# System-scope applications and app integrations.

{
    # programs.ladybird.enable = true; # disabled until more stable

    programs.firefox.enable = true;

    programs.helium = {
        enable = true;

        flags = [
            "--enable-features=TouchpadOverscrollHistoryNavigation"
        ];

        policies = {
            "BrowserSignin" = 0;
            "PasswordManagerEnabled" = false;
            "SyncDisabled" = true;

            "ManagedBookmarks" = [
                {
                    name = "NixOS";
                    children = [
                        {
                            name = "NixOS Search";
                            url = "https://search.nixos.org";
                        }
                        {
                            name = "Home Manager Options";
                            url = "https://home-manager-options.extranix.com/?query=&release=release-26.05";
                        }
                    ];
                }
                {
                    name = "Media";
                    children = [
                        {
                            name = "fmhy";
                            url = "https://fmhy.net";
                        }
                        {
                            name = "playstream";
                            url = "javascript:(()=>{document.body.innerHTML='';const b=document.createElement('button');b.textContent='%E2%96%B6 Play Stream';b.style='position:fixed;top:50%;left:50%;transform:translate(-50%,-50%);padding:1em 2em;font-size:20px;z-index:9999;background:#333;color:#fff;border:none;border-radius:8px;';b.onclick=()=%3E{const%20url=prompt(%22Enter%20stream%20link:%22);if(!url)return;setTimeout(()=%3E{document.body.innerHTML='';const%20s=document.createElement('script');s.src='https://cdn.jsdelivr.net/npm/hls.js@latest';s.onload=function(){const%20v=document.createElement('video');v.controls=true;v.autoplay=true;v.playsInline=true;v.setAttribute('webkit-playsinline','');v.style='position:fixed;top:0;left:0;width:100vw;height:100vh;z-index:9998;background:black;';document.body.appendChild(v);const%20btn=document.createElement('button');btn.innerText='%E2%9B%B6';btn.style='position:fixed;bottom:20px;right:20px;z-index:9999;padding:10px%2015px;font-size:20px;background:#222;color:#fff;border:none;border-radius:5px;opacity:0.7;';btn.onclick=()=%3E{if(document.fullscreenElement||document.webkitFullscreenElement){if(document.exitFullscreen)document.exitFullscreen();else%20if(document.webkitExitFullscreen)document.webkitExitFullscreen();}else{if(v.requestFullscreen)v.requestFullscreen();else%20if(v.webkitRequestFullscreen)v.webkitRequestFullscreen();}};document.body.appendChild(btn);const%20h=new%20Hls();h.loadSource(url);h.attachMedia(v);};document.head.appendChild(s);},%20100);};document.body.appendChild(b);})();";
                        }
                    ];
                }
                {
                    name = "College";
                    children = [
                        {
                            name = "Microsoft Apps";
                            url = "https://myapps.microsoft.com/";
                        }
                        {
                            name = "Canvas";
                            url = "https://whcgroup.instructure.com/";
                        }
                        {
                            name = "Google Classroom";
                            url = "https://classroom.google.com/u/1/h/st?pli=1";
                        }
                    ];
                }
                {
                    name = "Home Server";
                    children = [
                        {
                            name = "qBittorrent";
                            url = "http://homeserver:8080/";
                        }
                        {
                            name = "Seanime";
                            url = "http://homeserver:43211";
                        }
                        {
                            name = "Stremio";
                            url = "http://homeserver:11470";
                        }
                        {
                            name = "Koito";
                            url = "http://homeserver:4110/";
                        }
                        {
                            name = "Multi Scrobbler";
                            url = "http://homeserver:9078";
                        }
                    ];
                }
            ];

            # "ExtensionInstallForcelist" = [
            #   # proton pass
            #   "ghmbeldphafepmbegfdlkpapadhbakde;https://google.com"

            # ];
        };
    };

    programs.nautilus-open-any-terminal = {
        enable = true;
        terminal = "foot";
    };

    programs.appimage = {
        enable = true;
        binfmt = true;
    };

    # for caelestia, this needs to be system wide
    programs.gpu-screen-recorder = {
        enable = true;
        ui.enable = false;
    };

    environment.systemPackages = with pkgs; [
        nautilus
        gnutls

        # Security
        proton-vpn-cli
    ];
}
