{
    config,
    pkgs,
    inputs,
    ...
}:

{
    imports = [
        inputs.nixcord.homeModules.nixcord
    ];

    programs.nixcord = {
        enable = true;

        equibop.enable = true;
        discord.enable = false;
        vesktop.enable = false;

        # Client
        extraConfig = {
            discordBranch = "stable";
            mainWindowFrameless = true;
            customTitleBar = false;
            minimizeToTray = false;
            tray = true;
            arRPC = true;
            splashColor = "rgb(249, 224, 222)";
            splashBackground = "rgb(34, 23, 22)";
            staticTitle = true;
            enableMenu = true;
            spellCheckLanguages = [
                "en-US"
                "en"
            ];
            middleClickAutoscroll = false;
        };

        # 🔌 Plugin & Theme Settings (From settings.json)
        config = {
            useQuickCss = true;
            themeLinks = [ ];
            enabledThemes = [ "caelestia.theme.css" ];
            frameless = true;
            transparent = false;
            # enableOnlineThemes = true;
            # cleanPlugs = true;

            plugins = {
                noTrack = {
                    enable = true;
                    disableAnalytics = true;
                };
                settings = {
                    enable = true;
                    settingsLocation = "aboveNitro";
                    includeVencordInfoWhenCopying = true;
                };
                disableDeepLinks.enable = true;
                fixDiscordCss.enable = true;

                # UI Tweaks & Cleaners
                cleanerChannelGroups.enable = true;

                declutter = {
                    enable = true;
                    removeProfileFrame = true;
                    removeAvatarDecoration = false;
                    removeNameplate = true;
                    removeProfileEffect = true;
                    removeClanTag = true;
                    removeDisplayNameStyles = true;
                    alwaysShowUsername = true;
                    removeAudioMenus = true;
                    removeShopAboveDms = true;
                    removeQuestsAboveDms = true;
                    removeLibraryAboveDms = true;
                    removeFamilyCenterAboveDms = true;
                    removeServerBoostInfo = true;
                    removeBillingSettings = true;
                    removeGiftButton = true;
                    removeUnavailableEmojiPicker = true;
                };

                # Bypasses & Features
                fakeNitro = {
                    enable = true;
                    enableStickerBypass = true;
                    enableStreamQualityBypass = true;
                    enableEmojiBypass = true;
                    transformEmojis = true;
                    transformStickers = true;
                    transformCompoundSentence = false;
                };
                noNitroUpsell.enable = true;
                questify = {
                    enable = true;
                    disableRelocationNotices = true;
                    disableFriendsListPromo = true;
                    disableMembersListPromo = true;
                    disableAccountPanelPromo = true;
                    disableQuestsEverything = true;
                };

                # Video Streaming, Media, and Downloads
                equibopStreamFixes = {
                    enable = true;
                    unlockQualityOptions = true;
                    removeResolutionCap = true;
                    forceEncoderSettings = true;
                    preventDownscale = true;
                    keyframeInterval = 5000;
                    minBitrate = 500;
                    raiseBitrateCaps = true;
                    preventFramerateReduction = true;
                    bitsPerPixelPct = 8;
                };
                fixImagesQuality = {
                    enable = true;
                    originalImagesInChat = false;
                };
                imageZoom = {
                    enable = true;
                    size = 100.0;
                    zoom = 2.8;
                    nearestNeighbour = false;
                    square = false;
                    invertScroll = true;
                    zoomSpeed = 0.5;
                    saveZoomValues = true;
                };
                downloadAllAttachments.enable = true;
                directFileDownload.enable = true;
                fixFileExtensions.enable = true;

                # Text, Chat & Markdown
                clearUrls.enable = true;
                dontRoundMyTimestamps.enable = true;
                # shikiCodeblocks = {
                #   enable = true;
                #   theme = "https://githubusercontent.com";
                #   tryHljs = "SECONDARY";
                #   ignoredLanguages = "ansi";
                #   useDevIcon = "GREYSCALE";
                #   bgOpacity = 100.0;
                # };
                quoter = {
                    enable = true;
                    grayscale = true;
                    showWatermark = true;
                    saveAsGif = false;
                    watermark = "Made with Equicord";
                    quoteFont = "M PLUS Rounded 1c";
                };
                findReply = {
                    enable = true;
                    includePings = false;
                    includeAuthor = false;
                    hideButtonIfNoReply = true;
                };

                # Audio, Integration, & Navigation
                volumeBooster.enable = true;
                spotifyCrack = {
                    enable = true;
                    noSpotifyAutoPause = true;
                    keepSpotifyActivityOnIdle = false;
                };
                spotifyShareCommands.enable = true;
                tidalEmbeds.enable = true;
                webKeybinds = {
                    enable = true;
                    showNavigationButtons = true;
                    overrideCommonKeybinds = true;
                };
                webScreenShareFixes.enable = true;
                unlimitedAccounts = {
                    enable = true;
                    maxAccounts = 0;
                };
                betterFolders = {
                    enable = true;
                    sidebar = true;
                    showFolderIcon = 1;
                    sidebarAnim = true;
                };
                betterSettings = {
                    enable = true;
                    disableFade = true;
                    organizeMenu = true;
                    eagerLoad = true;
                };
                betterForwards = {
                    enable = true;
                    resendOnFail = true;
                };
                betterImageEditor.enable = true;
                betterInvites.enable = true;

                # Miscellaneous Helpers
                equiTweaks.enable = true;
                equicordHelper.enable = true;
                favoriteAnything.enable = true;
                friendshipRanks.enable = true;
                # ghosted = { enable = true; showIndicator = true; };
                ignoreCalls.enable = true;
                iLoveSpam.enable = true;
                crashHandler.enable = true;
            };
        };
    };
}
