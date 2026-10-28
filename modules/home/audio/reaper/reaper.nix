{ pkgs, inputs, ... }:

# generated with:
#  nix run github:9Prestidigitator/reaper-flake#reaper2nix -- --all-keys ~/.config/REAPER > reaper-config.nix
# and then enable reaper, reapack and SWS

{
    imports = [
        inputs.reaper-flake.homeModules.reaper
    ];

    # Unsupported boolean bitfield value 2: [reaper] tcpalign
    # ReaPack package snapshot is missing; start REAPER once before importing packages.
    # Raw INI imports are included; review runtime/state values before enabling them.
    programs.reaper = {
        enable = true;

        preferences = {
            appearance = {
                antialiasedFadesAndEnvelopes = false;
                dontAnimateAnyToolbarButtons = false;
                dontAnimateArmedActionToolbarButtons = true;
                dontScaleToolbarButtonsAbove1to1 = false;
                dontScaleToolbarButtonsBelow1to1 = false;
                filledAutomationEnvelopes = false;
                filledEnvelopesWhenDrawnOverMedia = false;
                framelessFloatingToolbarWindows = false;
                hideDockerTabsWhenSingleWindowAndSmallerThanPixels = 800;
                horizontalGridLinesInAutomationLanes = false;
                limitTcpSpacerHeightToLaneSize = true;
                trackControlPanels = {
                    alignTcpControlsWhenTrackIconsOrFixedItemLanesAreUsed = true;
                    allowReorderingEmptySlotsInTcpMcpFxLists = true;
                    fixedLaneCollapseButtonChangesDisplay = "bigSmallLanes";
                    folderCollapseButtonCyclesTrackHeights = "normalSmallHidden";
                    groupFxParametersWithInserts = false;
                    groupSendsWithFxInserts = false;
                    showSends = false;
                };
                zoomScrollOffset = {
                    horizontalZoomCenter = 3;
                };
            };
            audio = {
                autoBypassFxEvenWhenFxConfigurationOpen = false;
                autoBypassFxOnRecordArmAffectedTracksWhosePdcExceeds = {
                    enable = false;
                };
                onlyBypassWhileActuallyRecording = false;
                stopProcessingAudioWhileWarningOfFailedDiskWrites = false;
                temporarilyBypassOversamplingOnRecordArmAffectedTrack = false;
                virtualLoopbackAudioHardwareChannel = 0;
                warnWhenEnabledMidiDevicesAreNotPresent = false;
                warnWhenUnableToOpenAudioDevices = true;
                warnWhenUnableToOpenMidiDevices = true;
            };
            controlOscWeb = {
                warnWhenErrorsOpeningSurfaceMidiDevices = false;
            };
            editingBehavior = {
                automaticallyDeleteEmptyTracksCreatedByDraggingItemsBelowTheLastTrackAndBack = false;
                clearLoopPointsOnClickInRuler = false;
                clearTimeSelectionWhenEditCursorMovesOnClickInArrangeView = false;
                crossfadesStayTogetherDuringFadeEditsWhenTrimContentBehindMediaItemsIsEnabled = false;
                midiEditor = {
                    avoid = {
                        settingItemsOnNonPlayingLanesVisible = true;
                        settingItemsOnOtherTracksEditable = true;
                    };
                    behaviorForOpenItemsInBuiltInMidiEditor = "openAllSelectedMidiItems";
                    makeAllMidiItemsEditableByDefaultIfTheyAreVisibleInTheEditor = false;
                    oneMidiEditorPer = "project";
                    whenUsingOneMidiEditorPerProject = {
                        activeMidiItemFollowsSelectionChangesInArrangeView = {
                            enable = true;
                            type = "mediaItem";
                        };
                        closeEditorWhenTheActiveItemIsDeletedInTheArrangeView = false;
                        selectionIsLinkedToEditability = true;
                        selectionIsLinkedToVisibility = true;
                    };
                };
                moveEditCursorOn = {
                    clickingFixedLaneCompArea = false;
                    pastingInsertingMedia = false;
                    razorEditChange = false;
                    timeSelectionChange = true;
                };
                moveEditCursorToEndOfRecordedItemsOnRecordStop = false;
                mouseModifiers = {
                    importedContexts = [
                        "MM_CTX_ARRANGE_MMOUSE"
                        "MM_CTX_ARRANGE_MMOUSE_CLK"
                        "MM_CTX_ARRANGE_RMOUSE"
                        "MM_CTX_CURSORHANDLE"
                        "MM_CTX_ENVLANE"
                        "MM_CTX_ENVPT"
                        "MM_CTX_ENVSEG"
                        "MM_CTX_ENVSEG_DBLCLK"
                        "MM_CTX_ITEM"
                        "MM_CTX_ITEMEDGE"
                        "MM_CTX_ITEM_CLK"
                        "MM_CTX_ITEM_DBLCLK"
                        "MM_CTX_MIDI_CCLANE"
                        "MM_CTX_MIDI_NOTE"
                        "MM_CTX_MIDI_NOTE_CLK"
                        "MM_CTX_MIDI_NOTE_DBLCLK"
                        "MM_CTX_MIDI_PIANOROLL_CLK"
                        "MM_CTX_MIDI_PIANOROLL_DBLCLK"
                        "MM_CTX_MIDI_RMOUSE"
                        "MM_CTX_MIDI_RULER"
                        "MM_CTX_RULER"
                        "MM_CTX_TRACK"
                    ];
                    contexts = {
                        MM_CTX_ARRANGE_MMOUSE = {
                            mm_0 = {
                                action = 2;
                                mode = "m";
                            };
                        };
                        MM_CTX_ENVLANE_DBLCLK = {
                            mm_0 = {
                                action = 1;
                                mode = "m";
                            };
                        };
                        MM_CTX_ENVSEG = {
                            mm_0 = {
                                action = 7;
                                mode = "m";
                            };
                        };
                        MM_CTX_ITEM = {
                            mm_2 = {
                                action = 32;
                                mode = "m";
                            };
                            mm_3 = {
                                action = 3;
                                mode = "m";
                            };
                            mm_4 = {
                                action = 17;
                                mode = "m";
                            };
                        };
                        MM_CTX_ITEM_CLK = {
                            mm_0 = {
                                action = 3;
                                mode = "m";
                            };
                            mm_2 = {
                                action = 0;
                                mode = "m";
                            };
                        };
                        MM_CTX_ITEMFADE = {
                            mm_4 = {
                                action = 22;
                                mode = "m";
                            };
                        };
                        MM_CTX_MIDI_NOTE_CLK = {
                            mm_0 = {
                                action = 1;
                                mode = "m";
                            };
                            mm_4 = {
                                action = 2;
                                mode = "m";
                            };
                        };
                        MM_CTX_MIDI_PIANOROLL_CLK = {
                            mm_0 = {
                                action = 4;
                                mode = "m";
                            };
                        };
                        MM_CTX_TRACK = {
                            mm_0 = {
                                action = 0;
                                mode = "m";
                            };
                        };
                        MM_CTX_TRACK_CLK = {
                            mm_0 = {
                                action = 3;
                                mode = "m";
                            };
                        };
                    };
                };
            };
            general = {
                advancedUiSystemTweaks = {
                    customSplashScreenImage = "";
                    fontSizeAdjustment = 1.0;
                    uiScale = 1.5;
                };
                filenameAutoIncrement = {
                    ensureAutoIncrementedFilenamesHaveHigherNumberThanSimilarNamedFiles = false;
                    treatUnderscoreAndDashAsInterchangeable = true;
                };
                keyboardMultitouch = {
                    allowSpaceKeyForNavigationInWindows = false;
                    preventAltKeyFocusingMainMenu = false;
                    sendSpaceKeyFromPluginTextFieldsToMainWindow = false;
                };
                languagePack = "<>";
                paths = {
                    defaultProjectSavePath = "";
                    defaultRecordingPath = "";
                    defaultRenderPath = "";
                    doNotCopyOrMoveMediaFromTheFollowingPaths = [ ];
                    peakCache = {
                        alternatePath = "/tmp/rocco/REAPEAKS";
                        storeAllInAlternatePath = true;
                        useAlternatePathForPaths = "";
                    };
                };
                startupSettings = {
                    automaticallyCheckForNewVersions = false;
                    checkForMultipleInstancesWhenLaunching = true;
                    checkForMultipleInstancesWhenLaunchingWithProjectMedia = true;
                    createNewProjectTabWhenOpeningMedia = true;
                    openProjectOnStartup = 20;
                    showSplashScreenOnStartup = true;
                    skipAnimation = true;
                };
                unloadProjectsInBackgroundWhenQuitting = false;
            };
            plugIns = {
                autoDockNewFxChainWindows = false;
                autoFloatUiForFxCreatedViaFxBrowser = true;
                autoFloatUiForFxCreatedViaRightClickMenu = true;
                autoOpenFxBrowserWhenOpeningEmptyFxChain = {
                    enable = true;
                    hideChainUntilAdded = true;
                };
                autoOpenUiAfterDragDropEntireFxChain = false;
                automaticallyForegroundFloatingWindowIfOpenWhenSelectingFx = true;
                doNotCreateUndoPointsWhenClosingFxWindows = false;
                floatingFxPositioning = "cascade";
                fxChainPositioning = "cascade";
                lv2 = {
                    searchPaths = [ ];
                };
                onlyAllowOneFxChainWindowAtATime = {
                    enable = false;
                    onlyIfAnyFxWindowIsOpen = false;
                    openTrackFxWindowOnTrackSelectionChange = false;
                };
                onlyAllowOneFxFloatingAtATime = {
                    enable = false;
                    excludeMasterTrackFx = false;
                    excludeMonitoringFx = false;
                    onePerTrack = false;
                };
                preservePinMappingsWhenLoadingPresets = false;
                promptToCreateRoutingWhenInsertingNewMultichannelInstruments = true;
                showCommentFieldAboveFxUi = true;
                showCurrentTrackFxInFxButtonRightClickMenu = true;
                showFxChainButtonsAboveFxList = false;
                showFxListOnRightSideOfFxChainWindow = false;
                showFxStateAsAccessibleTextInName = false;
                vst = {
                    searchPaths = [
                        "~/.vst"
                        "~/.vst3"
                    ];
                };
            };
            project = {
                backups = {
                    autoSave = {
                        autoSaveInterval = {
                            minutes = 2;
                        };
                        autoSavePathForUnsavedProjects = {
                            path = "";
                        };
                        autoSaveToProjectFile = false;
                        autoSaveToTimestampedFileInAdditionalDirectory = {
                            enable = false;
                            limitBackupsToMostRecent = {
                                enable = true;
                                mode = "copiesForCurrentProject";
                            };
                            path = "";
                        };
                        autoSaveToTimestampedFileInProjectDirectory = {
                            enable = true;
                            limitAutoSavedBackupsToMostRecent = {
                                count = 20;
                                enable = true;
                                unit = "copies";
                            };
                            saveAutoSavedProjectBackupsToAutoSavesProjectSubdirectory = true;
                        };
                        autoSaveUnsavedProjectsToTemporaryFile = false;
                    };
                    whenSaving = {
                        preservePreviouslySavedVersionOfProjectAsProjectRppBak = false;
                        preservePreviouslySavedVersionsOfProjectAsProjectTimestampRppBak = {
                            enable = true;
                            limitBackupsToMostRecent = {
                                count = 20;
                                enable = true;
                                unit = "copies";
                            };
                            saveTimestampedBackupsToBackupsProjectSubdirectory = true;
                        };
                    };
                };
                defaultProjectTemplate = "";
                itemFadeDefaults = {
                    applyFadeInFadeOutCrossfadePreferencesToMidiItems = false;
                    fixedLaneCompAreas = true;
                    importedMediaItems = {
                        fadeInFadeOut = false;
                    };
                    limitSplitCreatedFadeCrossfadeTo = {
                        enable = false;
                    };
                    recordedMediaItems = {
                        fadeInFadeOut = true;
                        overlap = "noCrossfade";
                    };
                    rightClickOnCrossfadeSetsFadeShapeForOnlyOneSideOfTheCrossfade = false;
                    splitMediaItems = {
                        fadeInFadeOut = false;
                        overlap = "noCrossfade";
                        overlapCrossfadePosition = "right";
                    };
                    trimContentBehindMediaEditsEnabled = "respectToolbarAutoCrossfadeButton";
                    trimContentBehindRazorEditsEnabled = "noCrossfade";
                };
                itemLoopDefaults = {
                    loopSourceFor = {
                        gluedItems = false;
                        importedItems = true;
                        midiItems = false;
                        recordedItems = false;
                    };
                    timeSelectionAutoPunchAudioRecordingCreatesLoopableSelection = false;
                };
                projectLoading = {
                    showLoadStatusAndSplash = true;
                };
                trackSendDefaults = {
                    newVolumeEnvelopes = {
                        warnWhenChangingScalingChangesEnvelopeSound = true;
                    };
                };
            };
        };
        windows = {
            mixer = {
                groupFxParametersWithInserts = false;
                groupSendsWithFxInserts = false;
            };
            transport = {
                automaticallyScrollViewDuringPlayback = false;
                continuousScrolling = false;
            };
        };
        extensions = {
            reapack = {
                enable = true;

                installNewPackagesWhenSynchronizing = false;
                enablePrereleasesGlobally = false;
                promptToUninstallObsoletePackages = true;
                browser = {
                    expandSynonyms = true;
                };
                network = {
                    verifyPeer = true;
                    proxy = "";
                    refreshIndexCacheAfterSeconds = 604800;
                };
                repositories = [
                    {
                        name = "ReaPack";
                        url = "https://reapack.com/index.xml";
                        enable = true;
                        installNewPackages = "global";
                    }
                    {
                        name = "ReaTeam Scripts";
                        url = "https://github.com/ReaTeam/ReaScripts/raw/master/index.xml";
                        enable = true;
                        installNewPackages = "global";
                    }
                    {
                        name = "ReaTeam JSFX";
                        url = "https://github.com/ReaTeam/JSFX/raw/master/index.xml";
                        enable = true;
                        installNewPackages = "global";
                    }
                    {
                        name = "ReaTeam Themes";
                        url = "https://github.com/ReaTeam/Themes/raw/master/index.xml";
                        enable = true;
                        installNewPackages = "global";
                    }
                    {
                        name = "ReaTeam LangPacks";
                        url = "https://github.com/ReaTeam/LangPacks/raw/master/index.xml";
                        enable = true;
                        installNewPackages = "global";
                    }
                    {
                        name = "ReaTeam Extensions";
                        url = "https://github.com/ReaTeam/Extensions/raw/master/index.xml";
                        enable = true;
                        installNewPackages = "global";
                    }
                    {
                        name = "MPL Scripts";
                        url = "https://github.com/MichaelPilyavskiy/ReaScripts/raw/master/index.xml";
                        enable = true;
                        installNewPackages = "global";
                    }
                    {
                        name = "X-Raym Scripts";
                        url = "https://github.com/X-Raym/REAPER-ReaScripts/raw/master/index.xml";
                        enable = true;
                        installNewPackages = "global";
                    }
                    {
                        name = "FTC Tools";
                        url = "https://raw.githubusercontent.com/iliaspoulakis/Reaper-Tools/master/index.xml";
                        enable = true;
                        installNewPackages = "global";
                    }
                    {
                        name = "SMB";
                        url = "https://raw.githubusercontent.com/sakhnovkrg/ReaperSMBReapack/main/index.xml";
                        enable = true;
                        installNewPackages = "global";
                    }
                    {
                        name = "nvk-ReaScripts";
                        url = "https://nvk.tools/index.xml";
                        enable = true;
                        installNewPackages = "global";
                    }
                    {
                        name = "Reapertips";
                        url = "https://github.com/Reapertips/ReaScripts/raw/master/index.xml";
                        enable = true;
                        installNewPackages = "global";
                    }
                    {
                        name = "ReaFruit";
                        url = "https://reafruit-reapack.pages.dev/index.xml";
                        enable = false;
                        installNewPackages = "global";
                    }
                ];
            };
        };
        actions = {
            scripts = [
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS6c2efb3f983d062c88752f161da4cbbd6ab222e9";
                    description = "Custom: Default_7.0_theme_adjuster.lua";
                    path = "Cockos/Default_7.0_theme_adjuster.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS1ee9bb229dabffe151848d7efa3c10f748e1a1cf";
                    description = "Custom: lyrics.lua";
                    path = "Cockos/lyrics.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_1ee9bb229dabffe151848d7efa3c10f748e1a1cf";
                    description = "Custom: lyrics.lua";
                    path = "Cockos/lyrics.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS1cbf05b0c4f875518496f34a5ce45adefe05cb67";
                    description = "Custom: Default_6.0_theme_adjuster.lua";
                    path = "Cockos/Default_6.0_theme_adjuster.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS852f0872789b997921f7f9d40e6f997553bd5147";
                    description = "Custom: REAPER Update Utility.lua";
                    path = "FTC Tools/Various/REAPER Update Utility.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS17a6f44422b9b02298bb9c1ad7479aeea6a73e61";
                    description = "Custom: Colorize unthemeable areas to match active theme.lua";
                    path = "FTC Tools/LibSwell Colorize/Colorize unthemeable areas to match active theme.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS8a9762d1149873386e927d1017cbd8835f8776a6";
                    description = "Custom: Lokasenna_GUI Builder.lua";
                    path = "ReaTeam Scripts/Development/Lokasenna_GUI v2/Developer Tools/GUI Builder/Lokasenna_GUI Builder.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS879f5284e27871f48bca4588c639e17ae58b2f4b";
                    description = "Custom: Open Lokasenna_GUI v2 Developer Tools folder.lua";
                    path = "ReaTeam Scripts/Development/Lokasenna_GUI v2/Developer Tools/Open Lokasenna_GUI v2 Developer Tools folder.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS1c6ad1164e1d29bb4b1f2c1acf82f5853ce77875";
                    description = "Custom: Set Lokasenna_GUI v2 library path.lua";
                    path = "ReaTeam Scripts/Development/Lokasenna_GUI v2/Library/Set Lokasenna_GUI v2 library path.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS6b4644d86854e10895485f184942fb69ecc26177";
                    description = "Custom: ReaImGui_Demo.lua";
                    path = "ReaTeam Extensions/API/ReaImGui_Demo.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS02de4a63cf12c72510b6da7254c3f3df05dba45c";
                    description = "Custom: Gridbox.lua";
                    path = "FTC Tools/Adaptive grid/Gridbox.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS6a4ecd962e6101f6f55408dd535c25addd8de2e0";
                    description = "Custom: Adaptive grid menu.lua";
                    path = "FTC Tools/Adaptive grid/Adaptive grid menu.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_6a4ecd962e6101f6f55408dd535c25addd8de2e0";
                    description = "Custom: Adaptive grid menu.lua";
                    path = "FTC Tools/Adaptive grid/Adaptive grid menu.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS5510fe2d0110bb6512400b98d322994732559a3a";
                    description = "Custom: Adjust adaptive grid (mousewheel).lua";
                    path = "FTC Tools/Adaptive grid/Adjust adaptive grid (mousewheel).lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_5510fe2d0110bb6512400b98d322994732559a3a";
                    description = "Custom: Adjust adaptive grid (mousewheel).lua";
                    path = "FTC Tools/Adaptive grid/Adjust adaptive grid (mousewheel).lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS2cfca00b2d1d81e2d6d2c39637b89a0c7481dab8";
                    description = "Custom: Adjust fixed grid (mousewheel).lua";
                    path = "FTC Tools/Adaptive grid/Adjust fixed grid (mousewheel).lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_2cfca00b2d1d81e2d6d2c39637b89a0c7481dab8";
                    description = "Custom: Adjust fixed grid (mousewheel).lua";
                    path = "FTC Tools/Adaptive grid/Adjust fixed grid (mousewheel).lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS261eb9a474d90cdead32de6016faf56479999dbd";
                    description = "Custom: Adjust fixed grid by 1 ∕ divisor.lua";
                    path = "FTC Tools/Adaptive grid/Adjust fixed grid by 1 ∕ divisor.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_261eb9a474d90cdead32de6016faf56479999dbd";
                    description = "Custom: Adjust fixed grid by 1 ∕ divisor.lua";
                    path = "FTC Tools/Adaptive grid/Adjust fixed grid by 1 ∕ divisor.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS630f8c4ca67f8a167d4163b79bfd35ff7f9d04a7";
                    description = "Custom: Adjust fixed grid by divisor.lua";
                    path = "FTC Tools/Adaptive grid/Adjust fixed grid by divisor.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_630f8c4ca67f8a167d4163b79bfd35ff7f9d04a7";
                    description = "Custom: Adjust fixed grid by divisor.lua";
                    path = "FTC Tools/Adaptive grid/Adjust fixed grid by divisor.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS28404ee60c1235a0f485dcd8b0e46bfff7e02de7";
                    description = "Custom: Set grid to custom size (adaptive).lua";
                    path = "FTC Tools/Adaptive grid/Set grid to custom size (adaptive).lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_28404ee60c1235a0f485dcd8b0e46bfff7e02de7";
                    description = "Custom: Set grid to custom size (adaptive).lua";
                    path = "FTC Tools/Adaptive grid/Set grid to custom size (adaptive).lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RSd4c23469a25528b9075743ce7e7baf5e5c9edeaa";
                    description = "Custom: Set grid to fixed (adaptive).lua";
                    path = "FTC Tools/Adaptive grid/Set grid to fixed (adaptive).lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_d4c23469a25528b9075743ce7e7baf5e5c9edeaa";
                    description = "Custom: Set grid to fixed (adaptive).lua";
                    path = "FTC Tools/Adaptive grid/Set grid to fixed (adaptive).lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS18326a165ec53a69aedced71d97a0f95715a0a8a";
                    description = "Custom: Set grid to medium (adaptive).lua";
                    path = "FTC Tools/Adaptive grid/Set grid to medium (adaptive).lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_18326a165ec53a69aedced71d97a0f95715a0a8a";
                    description = "Custom: Set grid to medium (adaptive).lua";
                    path = "FTC Tools/Adaptive grid/Set grid to medium (adaptive).lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RSf612c71a2852e9cc682dbec04707f9e452448d6f";
                    description = "Custom: Set grid to narrow (adaptive).lua";
                    path = "FTC Tools/Adaptive grid/Set grid to narrow (adaptive).lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_f612c71a2852e9cc682dbec04707f9e452448d6f";
                    description = "Custom: Set grid to narrow (adaptive).lua";
                    path = "FTC Tools/Adaptive grid/Set grid to narrow (adaptive).lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS1fb81613e698d4904896ba4b41807c509c82fb25";
                    description = "Custom: Set grid to narrowest (adaptive).lua";
                    path = "FTC Tools/Adaptive grid/Set grid to narrowest (adaptive).lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_1fb81613e698d4904896ba4b41807c509c82fb25";
                    description = "Custom: Set grid to narrowest (adaptive).lua";
                    path = "FTC Tools/Adaptive grid/Set grid to narrowest (adaptive).lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS8156a582bcab3d91af2bb026e78690e99f4464da";
                    description = "Custom: Set grid to wide (adaptive).lua";
                    path = "FTC Tools/Adaptive grid/Set grid to wide (adaptive).lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_8156a582bcab3d91af2bb026e78690e99f4464da";
                    description = "Custom: Set grid to wide (adaptive).lua";
                    path = "FTC Tools/Adaptive grid/Set grid to wide (adaptive).lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS6cfdd0fdb5c663ee17de0ad5c11906120da625e9";
                    description = "Custom: Set grid to widest (adaptive).lua";
                    path = "FTC Tools/Adaptive grid/Set grid to widest (adaptive).lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_6cfdd0fdb5c663ee17de0ad5c11906120da625e9";
                    description = "Custom: Set grid to widest (adaptive).lua";
                    path = "FTC Tools/Adaptive grid/Set grid to widest (adaptive).lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RSfe34dfbd5236dcdf35a97e171bb7a4ab757a9a4d";
                    description = "Custom: Chordbox.lua";
                    path = "FTC Tools/Transport/Chordbox.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RSff0957acd908ac1a809c8b9aa70a0aa73d2ce162";
                    description = "Custom: Lil Chordbox.lua";
                    path = "FTC Tools/MIDI editor/Lil Chordbox.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_ff0957acd908ac1a809c8b9aa70a0aa73d2ce162";
                    description = "Custom: Lil Chordbox.lua";
                    path = "FTC Tools/MIDI editor/Lil Chordbox.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS33dfe333bcce24cc623adeb907502109ad7c7c21";
                    description = "Custom: Reapertips_TunerBox toggle.lua";
                    path = "Reapertips/Tuner/Reapertips_TunerBox toggle.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS1ee379fd3b4fac44aa67935220b351735c3f7849";
                    description = "Custom: Reapertips_TunerBox.lua";
                    path = "Reapertips/Tuner/Reapertips_TunerBox.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS86fb6ba4fe28459816a1937af8723e83eed60fdc";
                    description = "Custom: pandabot_ChordGun decrement chord inversion.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun decrement chord inversion.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_86fb6ba4fe28459816a1937af8723e83eed60fdc";
                    description = "Custom: pandabot_ChordGun decrement chord inversion.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun decrement chord inversion.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS5a808693f62d570bbda6fc4042c0579e10539098";
                    description = "Custom: pandabot_ChordGun decrement chord type.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun decrement chord type.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_5a808693f62d570bbda6fc4042c0579e10539098";
                    description = "Custom: pandabot_ChordGun decrement chord type.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun decrement chord type.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS9fad3a998ee7ea3460bb68be4ee688f5d28ff3e2";
                    description = "Custom: pandabot_ChordGun decrement octave.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun decrement octave.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_9fad3a998ee7ea3460bb68be4ee688f5d28ff3e2";
                    description = "Custom: pandabot_ChordGun decrement octave.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun decrement octave.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS3c18dd0f35d3a7211f5ba1b2f4846ce3bfa3c7f8";
                    description = "Custom: pandabot_ChordGun decrement scale tonic note.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun decrement scale tonic note.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_3c18dd0f35d3a7211f5ba1b2f4846ce3bfa3c7f8";
                    description = "Custom: pandabot_ChordGun decrement scale tonic note.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun decrement scale tonic note.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS59d0020e69a76e374a61a11a4f87bb866bad537b";
                    description = "Custom: pandabot_ChordGun decrement scale type.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun decrement scale type.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_59d0020e69a76e374a61a11a4f87bb866bad537b";
                    description = "Custom: pandabot_ChordGun decrement scale type.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun decrement scale type.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RSe1d3e11937e9331ff1a314254e85a838aebcfc70";
                    description = "Custom: pandabot_ChordGun double grid size.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun double grid size.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_e1d3e11937e9331ff1a314254e85a838aebcfc70";
                    description = "Custom: pandabot_ChordGun double grid size.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun double grid size.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RSbd50ef003f0d6f4cd7ad40444cf032a4cab35fbc";
                    description = "Custom: pandabot_ChordGun halve grid size.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun halve grid size.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_bd50ef003f0d6f4cd7ad40444cf032a4cab35fbc";
                    description = "Custom: pandabot_ChordGun halve grid size.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun halve grid size.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS10555bb8b8497591248f36633f501dc7cac9174e";
                    description = "Custom: pandabot_ChordGun higher scale note 1.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun higher scale note 1.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_10555bb8b8497591248f36633f501dc7cac9174e";
                    description = "Custom: pandabot_ChordGun higher scale note 1.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun higher scale note 1.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RSaebcbf809f6c1322c771a08c3d174c32a5297136";
                    description = "Custom: pandabot_ChordGun higher scale note 2.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun higher scale note 2.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_aebcbf809f6c1322c771a08c3d174c32a5297136";
                    description = "Custom: pandabot_ChordGun higher scale note 2.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun higher scale note 2.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS9eabdfdb66cfb4fe063a2737f6ee95dd8c278ebe";
                    description = "Custom: pandabot_ChordGun higher scale note 3.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun higher scale note 3.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_9eabdfdb66cfb4fe063a2737f6ee95dd8c278ebe";
                    description = "Custom: pandabot_ChordGun higher scale note 3.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun higher scale note 3.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RSc16043c8181fac421bbefa06315b3b607d67b3a4";
                    description = "Custom: pandabot_ChordGun higher scale note 4.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun higher scale note 4.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_c16043c8181fac421bbefa06315b3b607d67b3a4";
                    description = "Custom: pandabot_ChordGun higher scale note 4.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun higher scale note 4.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS568a3ca62451a4a10d30cae5605d5136f2a618bb";
                    description = "Custom: pandabot_ChordGun higher scale note 5.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun higher scale note 5.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_568a3ca62451a4a10d30cae5605d5136f2a618bb";
                    description = "Custom: pandabot_ChordGun higher scale note 5.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun higher scale note 5.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS8425406de17c1ca4c71d9dd06150c4ca5ee8eed6";
                    description = "Custom: pandabot_ChordGun higher scale note 6.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun higher scale note 6.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_8425406de17c1ca4c71d9dd06150c4ca5ee8eed6";
                    description = "Custom: pandabot_ChordGun higher scale note 6.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun higher scale note 6.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RSb5a4a663ecdff915bad81bb4728dda25304c99ed";
                    description = "Custom: pandabot_ChordGun higher scale note 7.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun higher scale note 7.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_b5a4a663ecdff915bad81bb4728dda25304c99ed";
                    description = "Custom: pandabot_ChordGun higher scale note 7.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun higher scale note 7.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RSe36b8abe1b7b39e318796930224a7c10a873666f";
                    description = "Custom: pandabot_ChordGun increment chord inversion.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun increment chord inversion.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_e36b8abe1b7b39e318796930224a7c10a873666f";
                    description = "Custom: pandabot_ChordGun increment chord inversion.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun increment chord inversion.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS48e83ef1313e7156e96fe5208404749c4650464b";
                    description = "Custom: pandabot_ChordGun increment chord type.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun increment chord type.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_48e83ef1313e7156e96fe5208404749c4650464b";
                    description = "Custom: pandabot_ChordGun increment chord type.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun increment chord type.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS6dd5125905a5a5ff0fabebcfe806067710727f0e";
                    description = "Custom: pandabot_ChordGun increment octave.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun increment octave.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_6dd5125905a5a5ff0fabebcfe806067710727f0e";
                    description = "Custom: pandabot_ChordGun increment octave.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun increment octave.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS1889b37c3977f8a7d1e88cd6eb5d84f84f55ab9d";
                    description = "Custom: pandabot_ChordGun increment scale tonic note.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun increment scale tonic note.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_1889b37c3977f8a7d1e88cd6eb5d84f84f55ab9d";
                    description = "Custom: pandabot_ChordGun increment scale tonic note.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun increment scale tonic note.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS48964096f458065ee11fac74df3d615e7e753466";
                    description = "Custom: pandabot_ChordGun increment scale type.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun increment scale type.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_48964096f458065ee11fac74df3d615e7e753466";
                    description = "Custom: pandabot_ChordGun increment scale type.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun increment scale type.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS6dc82890a6a5d01d98c9aee29723c478d054bb36";
                    description = "Custom: pandabot_ChordGun lower scale note 1.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun lower scale note 1.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_6dc82890a6a5d01d98c9aee29723c478d054bb36";
                    description = "Custom: pandabot_ChordGun lower scale note 1.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun lower scale note 1.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS6c625ec1c8de16d0a63df1e301ea2a886c85e1bc";
                    description = "Custom: pandabot_ChordGun lower scale note 2.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun lower scale note 2.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_6c625ec1c8de16d0a63df1e301ea2a886c85e1bc";
                    description = "Custom: pandabot_ChordGun lower scale note 2.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun lower scale note 2.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RSd9c8113e64a6c9d47f80e0705449729cf4eb2889";
                    description = "Custom: pandabot_ChordGun lower scale note 3.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun lower scale note 3.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_d9c8113e64a6c9d47f80e0705449729cf4eb2889";
                    description = "Custom: pandabot_ChordGun lower scale note 3.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun lower scale note 3.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS18db3a8ef96bf2dece33a282869a4a2147ad5497";
                    description = "Custom: pandabot_ChordGun lower scale note 4.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun lower scale note 4.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_18db3a8ef96bf2dece33a282869a4a2147ad5497";
                    description = "Custom: pandabot_ChordGun lower scale note 4.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun lower scale note 4.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RSe674089f8d2b969bddc53819f7f84a8d0d55757e";
                    description = "Custom: pandabot_ChordGun lower scale note 5.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun lower scale note 5.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_e674089f8d2b969bddc53819f7f84a8d0d55757e";
                    description = "Custom: pandabot_ChordGun lower scale note 5.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun lower scale note 5.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RSc50b21f209a48b73ab78b1c31aaa7f7678eb3d33";
                    description = "Custom: pandabot_ChordGun lower scale note 6.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun lower scale note 6.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_c50b21f209a48b73ab78b1c31aaa7f7678eb3d33";
                    description = "Custom: pandabot_ChordGun lower scale note 6.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun lower scale note 6.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RSedf36859cfbf858a7ae7d49af7ee5c9bb4eda3cd";
                    description = "Custom: pandabot_ChordGun lower scale note 7.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun lower scale note 7.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_edf36859cfbf858a7ae7d49af7ee5c9bb4eda3cd";
                    description = "Custom: pandabot_ChordGun lower scale note 7.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun lower scale note 7.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RSd1f1b275193eb1d4e46d1a6a5c5f26bf2e2013b9";
                    description = "Custom: pandabot_ChordGun scale chord 1.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale chord 1.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_d1f1b275193eb1d4e46d1a6a5c5f26bf2e2013b9";
                    description = "Custom: pandabot_ChordGun scale chord 1.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale chord 1.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS2af61506929edb297be28616408ae9089f820bf2";
                    description = "Custom: pandabot_ChordGun scale chord 2.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale chord 2.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_2af61506929edb297be28616408ae9089f820bf2";
                    description = "Custom: pandabot_ChordGun scale chord 2.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale chord 2.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS4afbc5a9a7441634573709e50696bdc80f954309";
                    description = "Custom: pandabot_ChordGun scale chord 3.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale chord 3.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_4afbc5a9a7441634573709e50696bdc80f954309";
                    description = "Custom: pandabot_ChordGun scale chord 3.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale chord 3.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS9bc53b51c925282f29ff08ac3c84f375b6f49736";
                    description = "Custom: pandabot_ChordGun scale chord 4.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale chord 4.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_9bc53b51c925282f29ff08ac3c84f375b6f49736";
                    description = "Custom: pandabot_ChordGun scale chord 4.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale chord 4.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS493d533a7e57cc7e8a24642d75d3b9ed9d6c8f80";
                    description = "Custom: pandabot_ChordGun scale chord 5.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale chord 5.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_493d533a7e57cc7e8a24642d75d3b9ed9d6c8f80";
                    description = "Custom: pandabot_ChordGun scale chord 5.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale chord 5.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RSef3dff52939bac1200aac994254bc3ec1c21ad72";
                    description = "Custom: pandabot_ChordGun scale chord 6.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale chord 6.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_ef3dff52939bac1200aac994254bc3ec1c21ad72";
                    description = "Custom: pandabot_ChordGun scale chord 6.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale chord 6.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RSf938bed3ba2ff6511d3a24ae81b387feb6a7fc71";
                    description = "Custom: pandabot_ChordGun scale chord 7.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale chord 7.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_f938bed3ba2ff6511d3a24ae81b387feb6a7fc71";
                    description = "Custom: pandabot_ChordGun scale chord 7.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale chord 7.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS60303617ec284db1f7f168103293c41a0fbd5d57";
                    description = "Custom: pandabot_ChordGun scale note 1.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale note 1.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_60303617ec284db1f7f168103293c41a0fbd5d57";
                    description = "Custom: pandabot_ChordGun scale note 1.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale note 1.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS2f79e1d98804bd8172a1463ffb8acc6d12199250";
                    description = "Custom: pandabot_ChordGun scale note 2.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale note 2.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_2f79e1d98804bd8172a1463ffb8acc6d12199250";
                    description = "Custom: pandabot_ChordGun scale note 2.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale note 2.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS3670c59221b148e9223413939034969d434baead";
                    description = "Custom: pandabot_ChordGun scale note 3.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale note 3.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_3670c59221b148e9223413939034969d434baead";
                    description = "Custom: pandabot_ChordGun scale note 3.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale note 3.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS785d31c1de4aff0234425f22edbaaf6d84028954";
                    description = "Custom: pandabot_ChordGun scale note 4.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale note 4.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_785d31c1de4aff0234425f22edbaaf6d84028954";
                    description = "Custom: pandabot_ChordGun scale note 4.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale note 4.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS83300f822be07bddee0abf222ad3922c258dd220";
                    description = "Custom: pandabot_ChordGun scale note 5.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale note 5.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_83300f822be07bddee0abf222ad3922c258dd220";
                    description = "Custom: pandabot_ChordGun scale note 5.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale note 5.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS34fe226f088960269183d87b3ac73e6fa532cb7f";
                    description = "Custom: pandabot_ChordGun scale note 6.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale note 6.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_34fe226f088960269183d87b3ac73e6fa532cb7f";
                    description = "Custom: pandabot_ChordGun scale note 6.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale note 6.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS6e0389b1ecdc70abc87e873760f37be71d5dbf65";
                    description = "Custom: pandabot_ChordGun scale note 7.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale note 7.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_6e0389b1ecdc70abc87e873760f37be71d5dbf65";
                    description = "Custom: pandabot_ChordGun scale note 7.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun scale note 7.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS944dd8d967942d55db9e177c95701c1a94f67bae";
                    description = "Custom: pandabot_ChordGun stop all notes from playing.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun stop all notes from playing.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_944dd8d967942d55db9e177c95701c1a94f67bae";
                    description = "Custom: pandabot_ChordGun stop all notes from playing.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun stop all notes from playing.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RSb370f6c4cd5313cb240c43395093e685a8b1c2c2";
                    description = "Custom: pandabot_ChordGun.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_b370f6c4cd5313cb240c43395093e685a8b1c2c2";
                    description = "Custom: pandabot_ChordGun.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGun.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS79f196f580b27694fc304fbc8fc82271f22d3e66";
                    description = "Custom: pandabot_ChordGunMini.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGunMini.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 32060;
                    commandId = "RS7d3c_79f196f580b27694fc304fbc8fc82271f22d3e66";
                    description = "Custom: pandabot_ChordGunMini.lua";
                    path = "ReaTeam Scripts/Various/pandabot_ChordGun/pandabot_ChordGunMini.lua";
                    location = "scripts";
                }
                {
                    flags = 4;
                    section = 0;
                    commandId = "RS05c2f7f097ab9153c188e68d131891ec9b10abb8";
                    description = "Custom: Live_Drum_Looper.lua";
                    path = "/home/rocco/Downloads/Live_Drum_Looper.lua";
                    location = "absolute";
                }
            ];
            customActions = [
                {
                    name = "Custom: Vari speed Down";
                    description = "Custom: Custom: Vari speed Down";
                    commandId = "b37c870f1fd83d9dc74da63fff3f686d";
                    section = 0;
                    actions = [
                        "_SWS_UNSELALL"
                        "_BR_SEL_ALL_ITEMS_MIDI"
                        40205
                        40205
                        40205
                        40523
                        40523
                        40523
                        "_SWS_UNSELALL"
                    ];
                    consolidateUndoPoints = false;
                    showInActionsMenu = false;
                }
                {
                    name = "Custom: Vari Speed Up";
                    description = "Custom: Custom: Vari Speed Up";
                    commandId = "fc18eed7bc59c491429d6a1e6f92ba37";
                    section = 0;
                    actions = [
                        "_SWS_UNSELALL"
                        "_BR_SEL_ALL_ITEMS_MIDI"
                        40204
                        40204
                        40204
                        40522
                        40522
                        40522
                        "_SWS_UNSELALL"
                    ];
                    consolidateUndoPoints = false;
                    showInActionsMenu = false;
                }
            ];
            keyBindings = [
                {
                    modifierFlags = 9;
                    keyCode = 81;
                    command = 0;
                    section = 0;
                    comment = "Main : Ctrl+Q : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 25;
                    keyCode = 76;
                    command = 0;
                    section = 0;
                    comment = "Main : Ctrl+Alt+L : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 25;
                    keyCode = 82;
                    command = 0;
                    section = 0;
                    comment = "Main : Ctrl+Alt+R : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 13;
                    keyCode = 78;
                    command = 0;
                    section = 0;
                    comment = "Main : Ctrl+Shift+N : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 5;
                    keyCode = 48;
                    command = 0;
                    section = 0;
                    comment = "Main : Shift+0 : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 5;
                    keyCode = 57;
                    command = 0;
                    section = 0;
                    comment = "Main : Shift+9 : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 5;
                    keyCode = 56;
                    command = 0;
                    section = 0;
                    comment = "Main : Shift+8 : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 5;
                    keyCode = 55;
                    command = 0;
                    section = 0;
                    comment = "Main : Shift+7 : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 1;
                    keyCode = 78;
                    command = 0;
                    section = 0;
                    comment = "Main : N : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 5;
                    keyCode = 54;
                    command = 0;
                    section = 0;
                    comment = "Main : Shift+6 : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 5;
                    keyCode = 53;
                    command = 0;
                    section = 0;
                    comment = "Main : Shift+5 : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 5;
                    keyCode = 52;
                    command = 0;
                    section = 0;
                    comment = "Main : Shift+4 : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 5;
                    keyCode = 51;
                    command = 0;
                    section = 0;
                    comment = "Main : Shift+3 : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 17;
                    keyCode = 77;
                    command = 0;
                    section = 0;
                    comment = "Main : Alt+M : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 17;
                    keyCode = 84;
                    command = 0;
                    section = 0;
                    comment = "Main : Alt+T : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 1;
                    keyCode = 104;
                    command = 0;
                    section = 0;
                    comment = "Main : NumPad 8 : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 9;
                    keyCode = 32806;
                    command = 0;
                    section = 0;
                    comment = "Main : Ctrl+Up : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 13;
                    keyCode = 32806;
                    command = 0;
                    section = 0;
                    comment = "Main : Ctrl+Shift+Up : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 13;
                    keyCode = 32808;
                    command = 0;
                    section = 0;
                    comment = "Main : Ctrl+Shift+Down : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 13;
                    keyCode = 32805;
                    command = 0;
                    section = 0;
                    comment = "Main : Ctrl+Shift+Left : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 13;
                    keyCode = 32807;
                    command = 0;
                    section = 0;
                    comment = "Main : Ctrl+Shift+Right : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 1;
                    keyCode = 83;
                    command = 1157;
                    section = 0;
                    comment = "Main : S : OVERRIDE DEFAULT : Options: Toggle snapping";
                }
                {
                    modifierFlags = 17;
                    keyCode = 83;
                    command = 40012;
                    section = 0;
                    comment = "Main : Alt+S : OVERRIDE DEFAULT : Item: Split items at edit or play cursor (select right)";
                }
                {
                    modifierFlags = 1;
                    keyCode = 32;
                    command = 40044;
                    section = 0;
                    comment = "Main : Space : OVERRIDE DEFAULT : Transport: Play/stop";
                }
                {
                    modifierFlags = 5;
                    keyCode = 32806;
                    command = 40117;
                    section = 0;
                    comment = "Main : Shift+Up : OVERRIDE DEFAULT : Item edit: Move items/envelope points up one track/a bit";
                }
                {
                    modifierFlags = 5;
                    keyCode = 32808;
                    command = 40118;
                    section = 0;
                    comment = "Main : Shift+Down : OVERRIDE DEFAULT : Item edit: Move items/envelope points down one track/a bit";
                }
                {
                    modifierFlags = 1;
                    keyCode = 98;
                    command = 40118;
                    section = 0;
                    comment = "Main : NumPad 2 : OVERRIDE DEFAULT : Item edit: Move items/envelope points down one track/a bit";
                }
                {
                    modifierFlags = 5;
                    keyCode = 84;
                    command = 40131;
                    section = 0;
                    comment = "Main : Shift+T : OVERRIDE DEFAULT : Take: Crop to active take in items";
                }
                {
                    modifierFlags = 1;
                    keyCode = 49;
                    command = 40161;
                    section = 0;
                    comment = "Main : 1 : OVERRIDE DEFAULT : Markers: Go to marker 01";
                }
                {
                    modifierFlags = 5;
                    keyCode = 77;
                    command = 40183;
                    section = 0;
                    comment = "Main : Shift+M : OVERRIDE DEFAULT : Item properties: Toggle items/tracks mute (depending on focus)";
                }
                {
                    modifierFlags = 5;
                    keyCode = 113;
                    command = 40204;
                    section = 0;
                    comment = "Main : Shift+F2 : Item properties: Pitch item up one semitone";
                }
                {
                    modifierFlags = 5;
                    keyCode = 112;
                    command = 40205;
                    section = 0;
                    comment = "Main : Shift+F1 : OVERRIDE DEFAULT : Item properties: Pitch item down one semitone";
                }
                {
                    modifierFlags = 5;
                    keyCode = 89;
                    command = 40224;
                    section = 0;
                    comment = "Main : Shift+Y : Take: Explode takes of items across tracks";
                }
                {
                    modifierFlags = 5;
                    keyCode = 78;
                    command = 40254;
                    section = 0;
                    comment = "Main : Shift+N : OVERRIDE DEFAULT : Item properties: Normalize items (to loudest item) to +0dB peak";
                }
                {
                    modifierFlags = 1;
                    keyCode = 66;
                    command = 40298;
                    section = 0;
                    comment = "Main : B : Track: Toggle FX bypass for current/last touched track";
                }
                {
                    modifierFlags = 5;
                    keyCode = 65;
                    command = 40299;
                    section = 0;
                    comment = "Main : Shift+A : Item: Move to media source preferred position (BWF timecode start offset)";
                }
                {
                    modifierFlags = 5;
                    keyCode = 8;
                    command = 40315;
                    section = 0;
                    comment = "Main : Shift+Backspace : Item: Auto trim/split items (remove silence)...";
                }
                {
                    modifierFlags = 5;
                    keyCode = 115;
                    command = 40515;
                    section = 0;
                    comment = "Main : Shift+F4 : OVERRIDE DEFAULT : Item properties: Pitch item up one octave";
                }
                {
                    modifierFlags = 5;
                    keyCode = 114;
                    command = 40516;
                    section = 0;
                    comment = "Main : Shift+F3 : Item properties: Pitch item down one octave";
                }
                {
                    modifierFlags = 1;
                    keyCode = 112;
                    command = 40677;
                    section = 0;
                    comment = "Main : F1 : Options: Show sends in TCP (when size permits)";
                }
                {
                    modifierFlags = 5;
                    keyCode = 68;
                    command = 40697;
                    section = 0;
                    comment = "Main : Shift+D : Remove items/tracks/envelope points (depending on focus)";
                }
                {
                    modifierFlags = 1;
                    keyCode = 32814;
                    command = 40697;
                    section = 0;
                    comment = "Main : Delete : OVERRIDE DEFAULT : Remove items/tracks/envelope points (depending on focus)";
                }
                {
                    modifierFlags = 1;
                    keyCode = 65;
                    command = 40746;
                    section = 0;
                    comment = "Main : A : Item: Split item under mouse cursor (ignore grouping, no change selection)";
                }
                {
                    modifierFlags = 0;
                    keyCode = 61;
                    command = 40926;
                    section = 0;
                    comment = "Main : = : OVERRIDE DEFAULT : Envelope: Toggle show all active envelopes for all tracks";
                }
                {
                    modifierFlags = 21;
                    keyCode = 84;
                    command = 41046;
                    section = 0;
                    comment = "Main : Alt+Shift+T : OVERRIDE DEFAULT : Toggle show master tempo envelope";
                }
                {
                    modifierFlags = 5;
                    keyCode = 117;
                    command = 41051;
                    section = 0;
                    comment = "Main : Shift+F6 : OVERRIDE DEFAULT : Item properties: Toggle take reverse";
                }
                {
                    modifierFlags = 5;
                    keyCode = 87;
                    command = 41848;
                    section = 0;
                    comment = "Main : Shift+W : OVERRIDE DEFAULT : Item: Add stretch marker at mouse position";
                }
                {
                    modifierFlags = 0;
                    keyCode = 96;
                    command = 41882;
                    section = 0;
                    comment = "Main : ` : OVERRIDE DEFAULT : View: Show monitoring FX chain";
                }
                {
                    modifierFlags = 0;
                    keyCode = 45;
                    command = 41983;
                    section = 0;
                    comment = "Main : - : OVERRIDE DEFAULT : FX: Activate/bypass track/take envelope for last touched FX parameter";
                }
                {
                    modifierFlags = 5;
                    keyCode = 79;
                    command = 42082;
                    section = 0;
                    comment = "Main : Shift+O : Envelope: Insert automation item";
                }
                {
                    modifierFlags = 1;
                    keyCode = 48;
                    command = 42406;
                    section = 0;
                    comment = "Main : 0 : OVERRIDE DEFAULT : Razor edit: Clear all areas";
                }
                {
                    modifierFlags = 1;
                    keyCode = 67;
                    command = 42618;
                    section = 0;
                    comment = "Main : C : OVERRIDE DEFAULT : Mouse modifiers: Toggle arrange view override mouse modifiers B";
                }
                {
                    modifierFlags = 5;
                    keyCode = 69;
                    command = 42635;
                    section = 0;
                    comment = "Main : Shift+E : OVERRIDE DEFAULT : Take: Explode takes on selected tracks to fixed lanes";
                }
                {
                    modifierFlags = 8;
                    keyCode = 61;
                    command = 42655;
                    section = 0;
                    comment = "Main : Ctrl+= : Item: Maximize height of selected items in free item positioning mode";
                }
                {
                    modifierFlags = 5;
                    keyCode = 116;
                    command = 43466;
                    section = 0;
                    comment = "Main : Shift+F5 : OVERRIDE DEFAULT : Item edit: Phase alignment...";
                }
                {
                    modifierFlags = 1;
                    keyCode = 32801;
                    command = 43674;
                    section = 0;
                    comment = "Main : Page Up : OVERRIDE DEFAULT : Peaks: Increase peaks display zoom 2x for project";
                }
                {
                    modifierFlags = 1;
                    keyCode = 32802;
                    command = 43675;
                    section = 0;
                    comment = "Main : Page Down : OVERRIDE DEFAULT : Peaks: Decrease peaks display zoom 0.5x for project";
                }
                {
                    modifierFlags = 5;
                    keyCode = 32805;
                    command = 43735;
                    section = 0;
                    comment = "Main : Shift+Left : OVERRIDE DEFAULT : Item edit: Move items/envelope points left to grid";
                }
                {
                    modifierFlags = 5;
                    keyCode = 32807;
                    command = 43736;
                    section = 0;
                    comment = "Main : Shift+Right : OVERRIDE DEFAULT : Item edit: Move items/envelope points right to grid";
                }
                {
                    modifierFlags = 25;
                    keyCode = 90;
                    command = 50124;
                    section = 0;
                    comment = "Main : Ctrl+Alt+Z : OVERRIDE DEFAULT : Media explorer: Show/hide media explorer";
                }
                {
                    modifierFlags = 5;
                    keyCode = 73;
                    command = "_XENAKIOS_PANTAKESOFITEMSYM";
                    section = 0;
                    comment = "Main : Shift+I : Xenakios/SWS: Pan takes of item symmetrically";
                }
                {
                    modifierFlags = 17;
                    keyCode = 73;
                    command = "_XENAKIOS_IMPLODEITEMSPANSYMMETRICALLY";
                    section = 0;
                    comment = "Main : Alt+I : Xenakios/SWS: Implode items to takes and pan symmetrically";
                }
                {
                    modifierFlags = 17;
                    keyCode = 49;
                    command = "_SWS_SETGRID_PRESERVE_TYPE_4";
                    section = 0;
                    comment = "Main : Alt+1 : OVERRIDE DEFAULT : SWS/AW: Set grid to 4 preserving grid type";
                }
                {
                    modifierFlags = 17;
                    keyCode = 50;
                    command = "_SWS_SETGRID_PRESERVE_TYPE_1";
                    section = 0;
                    comment = "Main : Alt+2 : OVERRIDE DEFAULT : SWS/AW: Set grid to 1 preserving grid type";
                }
                {
                    modifierFlags = 17;
                    keyCode = 51;
                    command = "_SWS_SETGRID_PRESERVE_TYPE_1_4";
                    section = 0;
                    comment = "Main : Alt+3 : OVERRIDE DEFAULT : SWS/AW: Set grid to 1/4 preserving grid type";
                }
                {
                    modifierFlags = 17;
                    keyCode = 52;
                    command = "_SWS_SETGRID_PRESERVE_TYPE_1_8";
                    section = 0;
                    comment = "Main : Alt+4 : OVERRIDE DEFAULT : SWS/AW: Set grid to 1/8 preserving grid type";
                }
                {
                    modifierFlags = 17;
                    keyCode = 53;
                    command = "_SWS_SETGRID_PRESERVE_TYPE_1_16";
                    section = 0;
                    comment = "Main : Alt+5 : OVERRIDE DEFAULT : SWS/AW: Set grid to 1/16 preserving grid type";
                }
                {
                    modifierFlags = 1;
                    keyCode = 123;
                    command = "_S&M_WNCLS3";
                    section = 0;
                    comment = "Main : F12 : SWS/S&M: Close all floating FX windows";
                }
                {
                    modifierFlags = 25;
                    keyCode = 88;
                    command = "_SMB_TOGGLE_WINDOW";
                    section = 0;
                    comment = "Main : Ctrl+Alt+X : OVERRIDE DEFAULT : SMB: Toggle media browser";
                }
                {
                    modifierFlags = 17;
                    keyCode = 76;
                    command = 0;
                    section = 0;
                    comment = "Main : Alt+L : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 5;
                    keyCode = 32802;
                    command = "_b37c870f1fd83d9dc74da63fff3f686d";
                    section = 0;
                    comment = "Main : Shift+Page Down : Custom: Custom: Vari speed Down";
                }
                {
                    modifierFlags = 5;
                    keyCode = 32801;
                    command = "_fc18eed7bc59c491429d6a1e6f92ba37";
                    section = 0;
                    comment = "Main : Shift+Page Up : Custom: Custom: Vari Speed Up";
                }
                {
                    modifierFlags = 0;
                    keyCode = 93;
                    command = "_RSb370f6c4cd5313cb240c43395093e685a8b1c2c2";
                    section = 0;
                    comment = "Main : ] : OVERRIDE DEFAULT : Script: pandabot_ChordGun.lua";
                }
                {
                    modifierFlags = 1;
                    keyCode = 32;
                    command = 1;
                    section = 102;
                    comment = "glob hotkey : Space :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 72;
                    command = 101;
                    section = 102;
                    comment = "glob hotkey : Ctrl+Shift+H :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 80;
                    command = 101;
                    section = 102;
                    comment = "glob hotkey : Ctrl+Shift+P :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 72;
                    command = 101;
                    section = 104;
                    comment = "glob hotkey alt 1 : Ctrl+Shift+H :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 80;
                    command = 101;
                    section = 104;
                    comment = "glob hotkey alt 1 : Ctrl+Shift+P :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 72;
                    command = 101;
                    section = 105;
                    comment = "glob hotkey alt 2 : Ctrl+Shift+H :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 80;
                    command = 101;
                    section = 105;
                    comment = "glob hotkey alt 2 : Ctrl+Shift+P :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 72;
                    command = 101;
                    section = 106;
                    comment = "glob hotkey alt 3 : Ctrl+Shift+H :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 80;
                    command = 101;
                    section = 106;
                    comment = "glob hotkey alt 3 : Ctrl+Shift+P :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 72;
                    command = 101;
                    section = 107;
                    comment = "glob hotkey alt 4 : Ctrl+Shift+H :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 80;
                    command = 101;
                    section = 107;
                    comment = "glob hotkey alt 4 : Ctrl+Shift+P :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 72;
                    command = 101;
                    section = 108;
                    comment = "glob hotkey alt 5 : Ctrl+Shift+H :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 80;
                    command = 101;
                    section = 108;
                    comment = "glob hotkey alt 5 : Ctrl+Shift+P :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 72;
                    command = 101;
                    section = 109;
                    comment = "glob hotkey alt 6 : Ctrl+Shift+H :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 80;
                    command = 101;
                    section = 109;
                    comment = "glob hotkey alt 6 : Ctrl+Shift+P :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 72;
                    command = 101;
                    section = 110;
                    comment = "glob hotkey alt 7 : Ctrl+Shift+H :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 80;
                    command = 101;
                    section = 110;
                    comment = "glob hotkey alt 7 : Ctrl+Shift+P :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 72;
                    command = 101;
                    section = 111;
                    comment = "glob hotkey alt 8 : Ctrl+Shift+H :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 80;
                    command = 101;
                    section = 111;
                    comment = "glob hotkey alt 8 : Ctrl+Shift+P :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 72;
                    command = 101;
                    section = 112;
                    comment = "glob hotkey alt 9 : Ctrl+Shift+H :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 80;
                    command = 101;
                    section = 112;
                    comment = "glob hotkey alt 9 : Ctrl+Shift+P :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 72;
                    command = 101;
                    section = 113;
                    comment = "glob hotkey alt 10 : Ctrl+Shift+H :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 80;
                    command = 101;
                    section = 113;
                    comment = "glob hotkey alt 10 : Ctrl+Shift+P :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 72;
                    command = 101;
                    section = 114;
                    comment = "glob hotkey alt 11 : Ctrl+Shift+H :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 80;
                    command = 101;
                    section = 114;
                    comment = "glob hotkey alt 11 : Ctrl+Shift+P :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 72;
                    command = 101;
                    section = 115;
                    comment = "glob hotkey alt 12 : Ctrl+Shift+H :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 80;
                    command = 101;
                    section = 115;
                    comment = "glob hotkey alt 12 : Ctrl+Shift+P :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 72;
                    command = 101;
                    section = 116;
                    comment = "glob hotkey alt 13 : Ctrl+Shift+H :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 80;
                    command = 101;
                    section = 116;
                    comment = "glob hotkey alt 13 : Ctrl+Shift+P :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 72;
                    command = 101;
                    section = 117;
                    comment = "glob hotkey alt 14 : Ctrl+Shift+H :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 80;
                    command = 101;
                    section = 117;
                    comment = "glob hotkey alt 14 : Ctrl+Shift+P :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 72;
                    command = 101;
                    section = 118;
                    comment = "glob hotkey alt 15 : Ctrl+Shift+H :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 80;
                    command = 101;
                    section = 118;
                    comment = "glob hotkey alt 15 : Ctrl+Shift+P :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 72;
                    command = 101;
                    section = 119;
                    comment = "glob hotkey alt 16 : Ctrl+Shift+H :";
                }
                {
                    modifierFlags = 13;
                    keyCode = 80;
                    command = 101;
                    section = 119;
                    comment = "glob hotkey alt 16 : Ctrl+Shift+P :";
                }
                {
                    modifierFlags = 1;
                    keyCode = 104;
                    command = 0;
                    section = 32060;
                    comment = "MIDI Editor : NumPad 8 : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 1;
                    keyCode = 98;
                    command = 0;
                    section = 32060;
                    comment = "MIDI Editor : NumPad 2 : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 17;
                    keyCode = 104;
                    command = 0;
                    section = 32060;
                    comment = "MIDI Editor : Alt+NumPad 8 : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 17;
                    keyCode = 98;
                    command = 0;
                    section = 32060;
                    comment = "MIDI Editor : Alt+NumPad 2 : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 17;
                    keyCode = 78;
                    command = 0;
                    section = 32060;
                    comment = "MIDI Editor : Alt+N : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 21;
                    keyCode = 78;
                    command = 0;
                    section = 32060;
                    comment = "MIDI Editor : Alt+Shift+N : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 17;
                    keyCode = 77;
                    command = 0;
                    section = 32060;
                    comment = "MIDI Editor : Alt+M : DISABLED DEFAULT";
                }
                {
                    modifierFlags = 5;
                    keyCode = 77;
                    command = 40055;
                    section = 32060;
                    comment = "MIDI Editor : Shift+M : Edit: Mute events (toggle)";
                }
                {
                    modifierFlags = 5;
                    keyCode = 32806;
                    command = 40177;
                    section = 32060;
                    comment = "MIDI Editor : Shift+Up : OVERRIDE DEFAULT : Edit: Move notes up one semitone";
                }
                {
                    modifierFlags = 5;
                    keyCode = 32808;
                    command = 40178;
                    section = 32060;
                    comment = "MIDI Editor : Shift+Down : OVERRIDE DEFAULT : Edit: Move notes down one semitone";
                }
                {
                    modifierFlags = 9;
                    keyCode = 32806;
                    command = 40179;
                    section = 32060;
                    comment = "MIDI Editor : Ctrl+Up : OVERRIDE DEFAULT : Edit: Move notes up one octave";
                }
                {
                    modifierFlags = 9;
                    keyCode = 32808;
                    command = 40180;
                    section = 32060;
                    comment = "MIDI Editor : Ctrl+Down : OVERRIDE DEFAULT : Edit: Move notes down one octave";
                }
                {
                    modifierFlags = 9;
                    keyCode = 76;
                    command = 40405;
                    section = 32060;
                    comment = "MIDI Editor : Ctrl+L : Set note ends to start of next note (legato)";
                }
                {
                    modifierFlags = 1;
                    keyCode = 32806;
                    command = 40500;
                    section = 32060;
                    comment = "MIDI Editor : Up : OVERRIDE DEFAULT : Activate next visible MIDI item";
                }
                {
                    modifierFlags = 1;
                    keyCode = 32808;
                    command = 40636;
                    section = 32060;
                    comment = "MIDI Editor : Down : OVERRIDE DEFAULT : Activate previous visible MIDI item";
                }
                {
                    modifierFlags = 1;
                    keyCode = 118;
                    command = 40794;
                    section = 32060;
                    comment = "MIDI Editor : F7 : View: Toggle show MIDI editor windows";
                }
            ];
        };
        menus = {
            "Main toolbar" = {
                entries = [
                    {
                        action = 40021;
                        label = "Project settings...";
                        icon = "RIPO_LKC_GrimSync_Wwise_ActorMixer_Vanilla.png";
                    }
                    {
                        action = 40029;
                        label = "Undo";
                    }
                    {
                        action = 40030;
                        label = "Redo";
                    }
                    {
                        action = 1162;
                        label = "Toggle ripple editing";
                        icon = "RIPO_LKC_GrimSync_Wwise_RandomContainer_Vanilla.png";
                        toolbarFlags = 1;
                    }
                    {
                        action = 40041;
                        label = "Enable auto-crossfade";
                    }
                    {
                        action = 1156;
                        label = "Enable item and track media/razor edit grouping";
                    }
                    {
                        action = 40070;
                        label = "Move envelope points with media items";
                    }
                    {
                        action = 1157;
                        label = "Enable snapping";
                    }
                    {
                        action = 40364;
                        label = "Enable metronome";
                        icon = "toolbar_metro.png";
                    }
                    {
                        action = 42616;
                        label = "Marquee selection";
                        toolbarFlags = 1;
                    }
                    {
                        action = 42618;
                        label = "Razor editing";
                        toolbarFlags = 1;
                    }
                ];
            };
        };
        layout = {
            mainWindow = {
                position = {
                    x = 70;
                    y = 20;
                };
                size = {
                    width = 2470;
                    height = 1400;
                };
                state = 0;
            };
            mixer = {
                position = {
                    x = 0;
                    y = 0;
                };
                size = {
                    width = 0;
                    height = 320;
                };
                visible = false;
                docked = true;
                maximized = false;
            };
            transport = {
                position = {
                    x = 70;
                    y = 20;
                };
                size = {
                    width = 1232;
                    height = 1400;
                };
                visible = true;
                docked = true;
                dockPosition = 768;
            };
            docks = {
                bottom = {
                    id = 0;
                    position = "bottom";
                    size = 1046;
                };
                left = {
                    id = 1;
                    position = "left";
                    selectedPanel = "explorer";
                    size = 389;
                };
                dock15 = {
                    id = 15;
                    mode = 98304;
                    selectedPanel = "toolbar:13";
                };
            };
            dockPreferences = {
                explorer = "0.50000000 1";
                "reaimgui:A2E60F06" = "0.19520867 1";
                toolbar = "-0.07142857 15";
                "toolbar:13" = "-0.07142857 15";
            };
        };
        ini = {
            files = {
                "reapack.ini" = {
                    about = {
                        state = "1 1,87 180,874 507";
                    };
                    browser = {
                        state = "1 1,414 426,950 475,1 0,0 23,1 345,2 105,3 55,4 95,5 70,6 0,7 105";
                    };
                    general = {
                        version = "4";
                    };
                    manager = {
                        state = "2 1,981 394,703 456,-1 0,0 155,1 656";
                    };
                };
                "reaper-mouse.ini" = {
                    MM_CTX_ARRANGE_B = {
                        name = "Razor editing";
                    };
                };
            };
            sections = {
                ".swell" = {
                    dir_browser = "581 373 600 400 280 120 140 0";
                    file_browser = "748 157 599 399 708 120 140 1";
                    gdk_borderless_window_mode = "auto (default is 1=dialog hint. 2=override redirect. 0=normal hint)";
                    gdk_fullscreen_dynamic = "auto (default is 1 on kwin, otherwise 0)";
                    gdk_fullscreen_for_owner_windows = "auto (default is 1 on kwin, otherwise 0)";
                    gdk_instant_menubar_inactivation = "auto (default is 1 if on Wayland, otherwise 0)";
                    gdk_owned_windows_in_tasklist = "auto (default is 0)";
                    gdk_owned_windows_keep_above = "auto (default is 1)";
                    max_open_files = "auto // (default is min of default or 16384)";
                    ui_scale = "1.0 // scales the sizes in libSwell.colortheme";
                    ui_scale_auto = "1 // set to 0 to disable system DPI detection (only used when ui_scale=1)";
                };
                ".swell_recent_path" = {
                    path0 = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October/bore you";
                    path1 = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October";
                    path10 = "/home/rocco/Music/Quadeca/I Didn't Mean To Haunt You";
                    path11 = "/home/rocco/Music/LAUSSE THE CAT/The Mocking Stars";
                    path2 = "/home/rocco/Desktop/DRUMS/00 FAVOURITES/09 OTHER/IR's";
                    path3 = "/home/rocco/Desktop/REAPER Projects/Mixes/Vibez/Substanzen";
                    path4 = "/home/rocco/Downloads/";
                    path5 = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October/gutter";
                    path6 = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October/what in the world";
                    path7 = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October/not again";
                    path8 = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October/johndoe (demo)";
                    path9 = "/home/rocco/Desktop/REAPER Projects/Mixes/Tash/ed hardy";
                };
                REAPER-fxadd = {
                    allp_root = "0";
                    cat_root = "0";
                    dev_root = "0";
                    lastview = "17";
                    uiflags = "2097152";
                    userf_root = "1";
                };
                Recent = {
                    recent01 = "/home/rocco/Desktop/REAPER Projects/Mixes/Quinny/Tragedy/Tragedy-Mix V1.RPP";
                    recent02 = "/home/rocco/Desktop/REAPER Projects/Production/2026/4. April/i said im in love/i said im in love.RPP";
                    recent03 = "/home/rocco/Desktop/REAPER Projects/Production/2026/9. September/chip/chip.RPP";
                    recent04 = "/home/rocco/Desktop/REAPER Projects/Mixes/Quinny/absence/twitter is dumb-Mix V1.RPP";
                    recent05 = "/home/rocco/Desktop/REAPER Projects/.Other/Made In Abyss/Made In Abyss.RPP";
                    recent06 = "/home/rocco/Desktop/REAPER Projects/Production/2026/9. September/six eight/six eight.RPP";
                    recent07 = "/home/rocco/Desktop/REAPER Projects/Production/2026/8. August/heartburn/heartburn.RPP";
                    recent08 = "/home/rocco/Desktop/REAPER Projects/Production/2026/9. September/quinny/flashing lights 2 cewl.RPP";
                    recent09 = "/home/rocco/Desktop/REAPER Projects/Mixes/2smoove/Now that loves gone/Now that loves gone-Mix V1/Now that loves gone-Mix V1.RPP";
                    recent10 = "/home/rocco/Desktop/REAPER Projects/Production/2026/8. August/where'd we go wrong/Oct 8th performance/where'd we go wrong-performance.RPP";
                    recent11 = "/home/rocco/Desktop/REAPER Projects/Production/2026/9. September/treefo lofo/treefo lofo.RPP";
                    recent12 = "/home/rocco/Desktop/REAPER Projects/Production/2026/9. September/All The Rage/All The Rage.RPP";
                    recent13 = "/home/rocco/Desktop/REAPER Projects/Production/2026/9. September/mad/mad.RPP";
                    recent14 = "/home/rocco/Desktop/REAPER Projects/Production/2026/9. September/take action/take action.RPP";
                    recent15 = "/home/rocco/Desktop/REAPER Projects/Production/2026/9. September/Duet/Duet.RPP";
                    recent16 = "/home/rocco/Desktop/REAPER Projects/Production/2026/7. July/dream/dream.RPP";
                    recent17 = "/home/rocco/Desktop/REAPER Projects/Production/2026/6. June/yeezy/yeezy.RPP";
                    recent18 = "/home/rocco/Desktop/REAPER Projects/Production/2026/9. September/quiet down/quiet down.RPP";
                    recent19 = "/home/rocco/Documents/REAPER Media/horror thing.RPP";
                    recent20 = "/home/rocco/Desktop/REAPER Projects/Production/2026/8. August/where'd we go wrong/ill come see you.RPP";
                    recent21 = "/home/rocco/Desktop/REAPER Projects/Production/2026/8. August/where'd we go wrong/Oct 8th performance-32bit-48kHz/where'd we go wrong-performance.RPP";
                    recent22 = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October/eastside/eastside.RPP";
                    recent23 = "/home/rocco/Desktop/REAPER Projects/Production/2026/2. Febuary/Soft Rock (25.02.26)/soft rock thing.rpp";
                    recent24 = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October/case/case.RPP";
                    recent25 = "/home/rocco/Desktop/REAPER Projects/.Other/fantasyworld/fantasyworld.RPP";
                    recent26 = "/home/rocco/Desktop/REAPER Projects/Production/2026/9. September/lobby/lobby.RPP";
                    recent27 = "/home/rocco/Desktop/REAPER Projects/Production/2026/9. September/so far away/so far away.RPP";
                    recent28 = "/home/rocco/Desktop/REAPER Projects/Production/2026/9. September/what is wrong with me/what is wrong with me.RPP";
                    recent29 = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October/sten/sten.RPP";
                    recent30 = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October/granular/granular.RPP";
                    recent31 = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October/lullabye/lullabye.RPP";
                    recent32 = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October/that room/that room.RPP";
                    recent33 = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October/college beat/college beat.RPP";
                    recent34 = "/home/rocco/Desktop/REAPER Projects/Production/2026/9. September/revenge/revenge.RPP";
                    recent35 = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October/sticks/sticks.RPP";
                    recent36 = "/home/rocco/Desktop/REAPER Projects/Production/2026/8. August/growing up/growing up.RPP";
                    recent37 = "/home/rocco/Desktop/REAPER Projects/Mixes/Juice WRLD/5. JW3/Drive Me Crazy/Drive Me Crazy-Mix V1.RPP";
                    recent38 = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October/waves/waves.RPP";
                    recent39 = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October/ruby/ruby.RPP";
                    recent40 = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October/i miss our facetimes/i miss our facetimes.RPP";
                    recent41 = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October/lose/lose.RPP";
                    recent42 = "/home/rocco/Desktop/REAPER Projects/Mixes/Tash/ed hardy/ed hardy.RPP";
                    recent43 = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October/johndoe (demo)/johndoe (demo).RPP";
                    recent44 = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October/not again/not again.RPP";
                    recent45 = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October/what in the world/what in the world.RPP";
                    recent46 = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October/gutter/gutter.RPP";
                    recent47 = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October/violence/violence.RPP";
                    recent48 = "/home/rocco/Desktop/REAPER Projects/Mixes/Vibez/Substanzen/substanzen-Mix V1.RPP";
                    recent49 = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October/in general/in general.RPP";
                    recent50 = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October/bore you/bore you.RPP";
                };
                RecentFX = {
                    Count = "16";
                    RecentFX01 = "reaeq";
                    RecentFX02 = "reapitch";
                    RecentFX03 = "crims";
                    RecentFX04 = "reasy";
                    RecentFX05 = "spif";
                    RecentFX06 = "reaverb";
                    RecentFX07 = "serum";
                    RecentFX08 = "q 4";
                    RecentFX09 = "rf-76";
                    RecentFX10 = "cla-76";
                    RecentFX11 = "filtrr";
                    RecentFX12 = "filtr";
                    RecentFX13 = "reas";
                    RecentFX14 = "cymati";
                    RecentFX15 = "deja";
                    RecentFX16 = "reat";
                };
                SWS = {
                    "BR - LoudnessPref" = "-23.000000 0 -41.000000 -14.000000";
                    "BR - StartupVersionCheck" = "1 0 1793181690";
                    CloseConsoleOnReturnKey = "0";
                    DragZoomScale = "0.10";
                    RecInputCheckWndPos = "344 283 326 148";
                    "Record input check" = "1";
                    SnMFind = "CD010000A30100008903000016020000000000000000000016";
                    ZoomPrefs = "0";
                };
                actions = {
                    wnd_height = "475";
                    wnd_left = "955";
                    wnd_top = "483";
                    wnd_vis = "0";
                    wnd_width = "701";
                };
                "color theme" = {
                    activetake_tag = "16777215";
                    areasel_drawmode = "156931";
                    areasel_fill = "1973790";
                    areasel_outline = "16777215";
                    areasel_outlinemode = "176896";
                    arrange_vgrid = "1973790";
                    auto_item_unsel = "2960685";
                    autogroup = "16777215";
                    cc_chase_drawmode = "147456";
                    col_arrangebg = "1973790";
                    col_buttonbg = "3552822";
                    col_cursor = "16760703";
                    col_cursor2 = "16764315";
                    col_env1 = "2787973";
                    col_env10 = "7335335";
                    col_env11 = "12434200";
                    col_env12 = "35466";
                    col_env13 = "16730276";
                    col_env14 = "8421440";
                    col_env15 = "16776224";
                    col_env16 = "11757158";
                    col_env2 = "7335335";
                    col_env3 = "11883260";
                    col_env4 = "16734420";
                    col_env5 = "7566076";
                    col_env6 = "4541696";
                    col_env7 = "16752207";
                    col_env8 = "13223961";
                    col_env9 = "16754965";
                    col_envlane1_divline = "12500917";
                    col_envlane2_divline = "11580070";
                    col_explorer_sel = "7335335";
                    col_explorer_seldm = "153858";
                    col_explorer_seledge = "5987163";
                    col_fadearm = "4605695";
                    col_fadearm2 = "6291295";
                    col_fadearm3 = "1973790";
                    col_gridlines = "4276545";
                    col_gridlines1dm = "150528";
                    col_gridlines2 = "5263440";
                    col_gridlines2dm = "196608";
                    col_gridlines3 = "5263440";
                    col_gridlines3dm = "163840";
                    col_main_3dhl = "1973790";
                    col_main_3dsh = "1973790";
                    col_main_bg = "-2144128205";
                    col_main_bg2 = "1973790";
                    col_main_editbk = "2960685";
                    col_main_resize2 = "1973790";
                    col_main_text = "15856106";
                    col_main_text2 = "11184810";
                    col_main_textshadow = "1973790";
                    col_mi_bg = "7895160";
                    col_mi_bg2 = "7895160";
                    col_mi_fade2 = "1973790";
                    col_mi_fade2_drawmode = "183299";
                    col_mi_fades = "4473924";
                    col_mi_label = "1973790";
                    col_mi_label_float = "7764086";
                    col_mi_label_float_sel = "9672339";
                    col_mi_label_sel = "1973790";
                    col_mi_left = "1973790";
                    col_mi_leftb = "163840";
                    col_mi_leftsel = "16777215";
                    col_mi_leftselb = "163840";
                    col_mixerbg = "1973790";
                    col_nodarkmodemiscwnd = "0";
                    col_offlinetext = "2631720";
                    col_peaksedge = "855309";
                    col_peaksedge2 = "855309";
                    col_peaksedgesel = "1315860";
                    col_peaksedgesel2 = "1315860";
                    col_peaksfade = "65280";
                    col_peaksfade2 = "255";
                    col_routingact = "7335335";
                    col_routinghl1 = "16777215";
                    col_routinghl2 = "0";
                    col_seltrack = "7895160";
                    col_seltrack2 = "-2142220208";
                    col_stretchmarker = "16777215";
                    col_stretchmarker_b = "1973790";
                    col_stretchmarker_h0 = "16515069";
                    col_stretchmarker_h1 = "16777215";
                    col_stretchmarker_h2 = "16515069";
                    col_stretchmarker_text = "1973790";
                    col_stretchmarker_tm = "7335335";
                    col_stretchmarkerm = "196608";
                    col_tcp_text = "11250603";
                    col_tcp_textsel = "11250603";
                    col_tl_bg = "1973790";
                    col_tl_bgsel = "11250603";
                    col_tl_bgsel2 = "16760703";
                    col_tl_fg = "8421504";
                    col_tl_fg2 = "6645349";
                    col_toolbar_frame = "3158064";
                    col_toolbar_text = "11250603";
                    col_toolbar_text_on = "4276801";
                    col_tr1_bg = "2105376";
                    col_tr1_divline = "2894892";
                    col_tr1_itembgsel = "8882055";
                    col_tr1_peaks = "1118481";
                    col_tr1_ps2 = "2039583";
                    col_tr2_bg = "2105376";
                    col_tr2_divline = "2894892";
                    col_tr2_itembgsel = "8882055";
                    col_tr2_peaks = "1052688";
                    col_tr2_ps2 = "2039583";
                    col_tracklistbg = "1973790";
                    col_trans_bg = "2500134";
                    col_trans_fg = "12763837";
                    col_transport_editbk = "3487029";
                    col_tsigmark = "1973790";
                    col_vubot = "15841342";
                    col_vuclip = "6053119";
                    col_vudbscale = "1";
                    col_vudbscale2 = "1";
                    col_vudoint = "0";
                    col_vuind1 = "4276801";
                    col_vuind2 = "12632256";
                    col_vuind3 = "7466407";
                    col_vuind4 = "65535";
                    col_vuintcol = "4276801";
                    col_vumid = "0";
                    col_vumidi = "7400870";
                    col_vutop = "6052956";
                    docker_bg = "1973790";
                    docker_selface = "1973790";
                    docker_shadow = "1973790";
                    docker_text = "11250603";
                    docker_text_sel = "15132390";
                    docker_unselface = "1973790";
                    env_item_mute = "34495";
                    env_item_pan = "8421376";
                    env_item_pitch = "16775968";
                    env_item_sampleedit = "12543";
                    env_item_vol = "128";
                    env_sends_mute = "569776";
                    env_track_mute = "6669014";
                    env_trim_vol = "7566076";
                    explorer_grid = "5987163";
                    explorer_pitchtext = "11250603";
                    fadearea_color = "16185078";
                    fadearea_drawmode = "131072";
                    fadezone_color = "2894892";
                    fadezone_drawmode = "176896";
                    genlist_bg = "3289650";
                    genlist_fg = "14209744";
                    genlist_grid = "1973790";
                    genlist_hilite = "16760703";
                    genlist_hilite_sel = "16761024";
                    genlist_selbg = "16760703";
                    genlist_selfg = "1973790";
                    genlist_seliabg = "11183520";
                    genlist_seliafg = "1973790";
                    group_0 = "655611";
                    group_1 = "7335335";
                    group_10 = "7929977";
                    group_11 = "12632064";
                    group_12 = "128";
                    group_13 = "32768";
                    group_14 = "8388608";
                    group_15 = "32896";
                    group_16 = "8388736";
                    group_17 = "8421376";
                    group_18 = "32960";
                    group_19 = "8437760";
                    group_2 = "16711680";
                    group_20 = "12615680";
                    group_21 = "32960";
                    group_22 = "12583040";
                    group_23 = "49280";
                    group_24 = "64";
                    group_25 = "16384";
                    group_26 = "4194304";
                    group_27 = "16448";
                    group_28 = "4194368";
                    group_29 = "4210688";
                    group_3 = "65535";
                    group_30 = "4194368";
                    group_31 = "4210688";
                    group_32 = "16777088";
                    group_33 = "8388736";
                    group_34 = "8453889";
                    group_35 = "16711808";
                    group_36 = "16776961";
                    group_37 = "8388609";
                    group_38 = "14745472";
                    group_39 = "8404864";
                    group_4 = "109945";
                    group_40 = "8453920";
                    group_41 = "14696320";
                    group_42 = "14745376";
                    group_43 = "8404768";
                    group_44 = "12648320";
                    group_45 = "8421248";
                    group_46 = "8453952";
                    group_47 = "12615552";
                    group_48 = "12648256";
                    group_49 = "8421184";
                    group_5 = "16776960";
                    group_50 = "14712704";
                    group_51 = "8404800";
                    group_52 = "8421152";
                    group_53 = "14712704";
                    group_54 = "12648224";
                    group_55 = "12599168";
                    group_56 = "10551168";
                    group_57 = "8437632";
                    group_58 = "8453984";
                    group_59 = "10534784";
                    group_6 = "192";
                    group_60 = "10551136";
                    group_61 = "8437600";
                    group_62 = "10551136";
                    group_63 = "8437600";
                    group_7 = "49152";
                    group_8 = "12582912";
                    group_9 = "49344";
                    guideline_color = "16760703";
                    guideline_drawmode = "170241";
                    inactive_take_overlay_col = "3158064";
                    inactive_take_overlay_mode = "163843";
                    io_3dhl = "4276545";
                    io_3dsh = "4276545";
                    io_text = "16777215";
                    item_grouphl = "16760703";
                    itembg_drawmode = "196608";
                    linkedlane_fill = "52223";
                    linkedlane_fillmode = "137217";
                    linkedlane_outline = "10808831";
                    linkedlane_outlinemode = "180224";
                    linkedlane_unsynced = "16760703";
                    linkedlane_unsynced_mode = "196352";
                    locked_overlay_col = "1973790";
                    locked_overlay_mode = "154627";
                    lpffadecol = "7335335";
                    lpffademode = "163840";
                    marker = "6052956";
                    marker_edge = "7631988";
                    marker_edge_sel = "11250603";
                    marker_lane_bg = "1973790";
                    marker_lane_text = "12369084";
                    marquee_drawmode = "170243";
                    marquee_fill = "11250603";
                    marquee_outline = "10724259";
                    marqueezoom_drawmode = "147458";
                    marqueezoom_fill = "11250603";
                    marqueezoom_outline = "7335335";
                    mcp_fx_bypassed = "5066061";
                    mcp_fx_normal = "11250603";
                    mcp_fx_offlined = "5066061";
                    mcp_fxparm_bypassed = "11250603";
                    mcp_fxparm_normal = "11250603";
                    mcp_fxparm_offlined = "6053119";
                    mcp_list_scrollbar = "5197647";
                    mcp_list_scrollbar_mode = "163840";
                    mcp_list_scrollbar_mouseover = "11250603";
                    mcp_list_scrollbar_mouseover_mode = "176896";
                    mcp_send_midihw = "5066061";
                    mcp_sends_levels = "4670000";
                    mcp_sends_muted = "5066061";
                    mcp_sends_normal = "11250603";
                    midi_ccbut = "5987163";
                    midi_ccbut_arrow = "14079702";
                    midi_ccbut_text = "11250603";
                    midi_editcurs = "16760703";
                    midi_endpt = "1973790";
                    midi_grid1 = "1776411";
                    midi_grid2 = "0";
                    midi_grid3 = "657930";
                    midi_griddm1 = "196608";
                    midi_griddm2 = "196608";
                    midi_griddm3 = "196608";
                    midi_gridh = "1973790";
                    midi_gridhc = "1973790";
                    midi_gridhcdm = "196608";
                    midi_gridhdm = "163840";
                    midi_inline_trackbg1 = "5460819";
                    midi_inline_trackbg2 = "16760703";
                    midi_itemctl = "12961221";
                    midi_leftbg = "2960685";
                    midi_notebg = "7109467";
                    midi_notefg = "3223857";
                    midi_notemute = "3487029";
                    midi_notemute_sel = "1579032";
                    midi_noteon_flash = "5921370";
                    midi_ofsn = "3881787";
                    midi_ofsnsel = "3881787";
                    midi_pkey1 = "16777215";
                    midi_pkey2 = "1973790";
                    midi_pkey3 = "5987163";
                    midi_rulerbg = "2500134";
                    midi_rulerfg = "11250603";
                    midi_selbg = "5987163";
                    midi_selbg_drawmode = "140801";
                    midi_selpitch1 = "8421504";
                    midi_selpitch2 = "5987163";
                    midi_trackbg1 = "2960685";
                    midi_trackbg2 = "2500134";
                    midi_trackbg_outer1 = "2500134";
                    midi_trackbg_outer2 = "2829099";
                    midieditorlist_bg = "2960685";
                    midieditorlist_bg2 = "2500134";
                    midieditorlist_fg = "11250603";
                    midieditorlist_fg2 = "11250603";
                    midieditorlist_grid = "2434341";
                    midieditorlist_selbg = "2960685";
                    midieditorlist_selbg2 = "3026478";
                    midieditorlist_selfg = "14079702";
                    midieditorlist_selfg2 = "11250603";
                    midieditorlist_seliabg = "11250603";
                    midieditorlist_seliafg = "0";
                    midifont_col_dark = "4210752";
                    midifont_col_dark_unsel = "1973790";
                    midifont_col_light = "12632256";
                    midifont_col_light_unsel = "14737632";
                    midifont_mode = "196608";
                    midifont_mode_unsel = "180224";
                    midioct = "5789784";
                    midioct_inline = "1973790";
                    mouseitem_color = "16760703";
                    mouseitem_mode = "163840";
                    mute_overlay_col = "2894892";
                    mute_overlay_mode = "176896";
                    pinned_track_gap = "3552822";
                    pinned_track_gap_mode = "163840";
                    playcursor_color = "16760703";
                    playcursor_drawmode = "163841";
                    playrate_edited = "2960685";
                    region = "5197647";
                    region_edge = "5197647";
                    region_edge_sel = "11250603";
                    region_lane_bg = "1973790";
                    region_lane_text = "1973790";
                    ruler_header_text = "11250603";
                    score_bg = "16777215";
                    score_fg = "1973790";
                    score_loop = "14461795";
                    score_sel = "16760703";
                    score_timesel = "14461795";
                    selcol_tr1_bg = "2500134";
                    selcol_tr2_bg = "2434341";
                    selitem_dot = "16760703";
                    selitem_tag = "16777215";
                    send_meter_tint_mode = "153088";
                    take_marker = "65535";
                    take_marker_sel = "617843";
                    tcp_list_scrollbar = "5197647";
                    tcp_list_scrollbar_mode = "163840";
                    tcp_list_scrollbar_mouseover = "11250603";
                    tcp_list_scrollbar_mouseover_mode = "163840";
                    tcp_pinned_track_gap = "1644825";
                    tcp_pinned_track_gap_mode = "163840";
                    tcp_pinned_track_gap_unreachable = "1973790";
                    tcplocked_color = "3684408";
                    tcplocked_drawmode = "180227";
                    timesel_drawmode = "153858";
                    timesig_sel_bg = "11828777";
                    toolbararmed_color = "6053119";
                    toolbararmed_drawmode = "131072";
                    track_lane_gutter = "8421504";
                    track_lane_gutter_drawmode = "147456";
                    track_lane_tabcol = "4276801";
                    track_lanesolo_tabcol = "5752319";
                    track_lanesolo_text = "13158600";
                    ts_lane_bg = "1973790";
                    ts_lane_text = "11250603";
                    vu_gr_bgcol = "2105376";
                    vu_gr_fgcol = "16760703";
                    windowtab_bg = "1973790";
                    wiring_activity = "7335335";
                    wiring_border = "10066329";
                    wiring_fader = "12615808";
                    wiring_grid = "3355443";
                    wiring_grid2 = "3026478";
                    wiring_horz_col = "4737096";
                    wiring_hwout = "4210752";
                    wiring_hwoutwire = "8421504";
                    wiring_media = "2113568";
                    wiring_parent = "8421440";
                    wiring_parentwire_border = "6579300";
                    wiring_parentwire_folder = "8421504";
                    wiring_parentwire_master = "12632256";
                    wiring_pin_connected = "6328416";
                    wiring_pin_disconnected = "2105408";
                    wiring_pin_normal = "12632256";
                    wiring_recbg = "5066085";
                    wiring_recinput = "4210816";
                    wiring_recinputwire = "8421631";
                    wiring_recitem = "2171199";
                    wiring_recv = "6052956";
                    wiring_send = "6052956";
                    wiring_sendwire = "8421504";
                    wiring_tbg = "2500134";
                    wiring_ticon = "13421772";
                };
                envmgr_track = {
                    colwid_0 = "423";
                    sort = "0";
                    wnd_height = "687";
                    wnd_width = "832";
                };
                itemprops = {
                    wnd_height = "693";
                    wnd_left = "543";
                    wnd_top = "735";
                    wnd_vis = "0";
                    wnd_width = "526";
                };
                jsfx = {
                    edit_searchmode = "0";
                    watch_c1 = "100";
                    watch_c2 = "110";
                    watch_c3 = "20";
                    watch_lh = "454";
                    watch_lmax = "0";
                    watch_lw = "959";
                    watch_lx = "801";
                    watch_ly = "516";
                };
                midiedit = {
                    colorwhat = "1";
                    dock = "0";
                    lane0 = "100 11 0";
                    lastdrummode = "0";
                    lastkeysnap = "0";
                    lastspac = "0.12500000";
                    lastswing = "0.000000";
                    lastvelhand = "0";
                    lastvelnum = "1";
                    numlanes = "1";
                    quantfilt = "0";
                    quantlensize = "-1.00000000";
                    quantmax = "100";
                    quantmin = "0";
                    quantmode = "1";
                    quantpossize = "-1.00000000";
                    quantstrength = "100";
                    quantswingstrength = "0.500000";
                    scnotes = "144";
                    shownotenames = "1";
                    snapflags = "0";
                    trackselwnd_w = "-250";
                    window_h = "1440";
                    window_max = "0";
                    window_w = "2560";
                    window_x = "243";
                    window_y = "195";
                };
                "mp3 encoder defaults" = {
                    default = "6C33706D40010000000000000A000000FFFFFFFF04000000400100000000000008";
                    default_size = "32";
                };
                nag = {
                    nag = "EECFE16AA7C250B7D6BE9C675737ED8E2734E9F9E18ECAD05E";
                };
                navigator = {
                    wnd_height = "283";
                    wnd_left = "483";
                    wnd_top = "430";
                    wnd_vis = "0";
                    wnd_width = "518";
                };
                "ogg opus encoder defaults" = {
                    default = "5367674F00002043000A00000002000000DF";
                    default_size = "17";
                };
                perf = {
                    display = "-16513";
                    wid1 = "95";
                    wid2 = "80";
                    wid3 = "40";
                    wid4 = "40";
                    wid6 = "80";
                    wnd_height = "669";
                    wnd_left = "1280";
                    wnd_top = "435";
                    wnd_vis = "0";
                    wnd_width = "855";
                };
                phasealign = {
                    wnd_height = "374";
                    wnd_left = "437";
                    wnd_top = "618";
                    wnd_vis = "0";
                    wnd_width = "855";
                };
                projbay = {
                    colwid_111 = "0";
                    colwid_211 = "0";
                    colwid_510 = "0";
                    colwid_511 = "0";
                    colwid_58 = "0";
                    colwid_59 = "0";
                    curbay_0 = "";
                    curtab_0 = "2";
                    previewvol = "1.000000";
                };
                projbay_0 = {
                    wnd_height = "485";
                    wnd_left = "759";
                    wnd_top = "304";
                    wnd_vis = "0";
                    wnd_width = "914";
                };
                reaimgui = {
                    dockingenable = "1";
                    dockingnosplit = "0";
                    dockingtransparentpayload = "0";
                    dockingwithshift = "0";
                    forcecpu_gdk = "0";
                    navcapturekbd = "0";
                    navcuralways = "0";
                    navenable = "1";
                    navmovemouse = "0";
                    nosavedsettings = "0";
                    renderer_gdk = "opengl3";
                };
                reaper = {
                    actioncolwid_0 = "135";
                    actioncolwid_1 = "473";
                    actioncolwid_2 = "56";
                    afxcfg_sz = "0";
                    alsa_indev = "hw:sofhdadsp";
                    alsa_outdev = "hw:sofhdadsp";
                    alsa_rtprio = "0";
                    apiconsole_h = "269";
                    apiconsole_w = "552";
                    apiconsole_x = "1546";
                    apiconsole_y = "693";
                    automuteval = "5.62341325";
                    bpminfnimport = "18";
                    bpmprojadj = "0";
                    ccresettab = "";
                    chooseproj_pos = "430 449 878 330";
                    color_tweak_flags = "0";
                    comment_h = "467";
                    comment_w = "646";
                    comment_x = "957";
                    comment_y = "510";
                    config_toolbar = "4879";
                    config_toolbar_h = "0";
                    configimport_rem = "0";
                    csurf_0 = "HTTP 0 7080 '' 'index.html' 0 ''";
                    csurf_cnt = "0";
                    custcolors_g = "B5573C009A9A9A00424242002D2D2D0035353500000000001B1B1B0000000000000000001B1B1B002020200020202000262626002C2C2C001B1B1B001E1E1E0005";
                    customactionwnd_h = "427";
                    customactionwnd_w = "687";
                    customactionwnd_x = "1256";
                    customactionwnd_y = "106";
                    custommenuwnd_h = "558";
                    custommenuwnd_w = "768";
                    custommenuwnd_x = "570";
                    custommenuwnd_y = "400";
                    dockcompactsingle = "3";
                    docker15_bottom = "661";
                    docker15_left = "354";
                    docker15_right = "1277";
                    docker15_top = "403";
                    dynsplit_x = "462";
                    dynsplit_y = "498";
                    edit_fontsize = "14";
                    fxadd_divx = "144";
                    fxadd_h = "365";
                    fxadd_vis = "0";
                    fxadd_w = "743";
                    fxadd_x = "569";
                    fxadd_y = "963";
                    griddot = "0";
                    hasrecentsec = "1";
                    hwfadex = "0";
                    hwfx_failed = "0";
                    iconpicker_h = "641";
                    iconpicker_w = "1139";
                    iconpicker_x = "1255";
                    iconpicker_y = "404";
                    importpath = "/home/rocco/Downloads";
                    insertmtrack = "1";
                    itemnotes = "0";
                    jack_launchcmd = "";
                    jack_rtprio = "-1";
                    lastnormtgt = "0.93325400";
                    lastnormtgt2 = "0.06309573";
                    lastproject = "";
                    lastprojuiref = "/home/rocco/Desktop/REAPER Projects/Production/2026/10. October/bore you/bore you.RPP";
                    lastrenderpath10 = "/home/rocco/Desktop/REAPER Projects/Mixes/Tash/fanum/Media";
                    lastrenderpath11 = "/home/rocco/Desktop/REAPER Projects/Mixes/Tash/fanum/Media/";
                    lastrenderpath12 = "/home/rocco/Desktop/REAPER Projects/Mixes/Y3/Subtracting/Subtracting-32bit-48kHz/";
                    lastrenderpath13 = "C:/Users/rocco/Downloads";
                    lastrenderpath14 = "/home/rocco/Desktop/REAPER Projects/Mixes/Tash/obsessed/obsessed-32bit-48kHz/";
                    lastrenderpath15 = "piano ting";
                    lastrenderpath16 = "C:/Users/rocco/Downloads";
                    lastrenderpath2 = "/home/rocco/Desktop/REAPER Projects/Production/2026/8. August/where'd we go wrong/Oct 8th performance/";
                    lastrenderpath3 = "/home/rocco/Desktop/REAPER Projects/Production/2026/8. August/ill come see you";
                    lastrenderpath4 = "/home/rocco/Desktop/REAPER Projects/Production/2026/8. August/where'd we go wrong/Oct 8th performance/Drum Samples/";
                    lastrenderpath5 = "/home/rocco/Downloads";
                    lastrenderpath6 = "/home/rocco/Desktop/REAPER Projects/Mixes/Quinny/absence/twitter is dumb-32bit-48kHz";
                    lastrenderpath7 = "/home/rocco/Desktop/REAPER Projects/Mixes/Vibez/Substanzen/Substanzen-32bit-48kHz/";
                    lastrenderpath8 = "/home/rocco/Desktop/DRUMS/03 TEMP SORTING/";
                    lastrenderpath9 = "/home/rocco/Desktop/REAPER Projects/Mixes/Tash/fanta/fanta-32bit-44.1kHz/";
                    lastscript = "/home/rocco/Downloads/Live_Drum_Looper.lua";
                    lastthemefn5 = "/home/rocco/.config/REAPER/ColorThemes/Reapertips Theme.ReaperTheme";
                    lb_font = "0C000000000000000000000000000000BC020000000000000302012248656C766574696361204E657565006C6400000000000000000000000000000004";
                    lb_font2 = "18000000000000000000000000000000BC020000000000000302012248656C766574696361204E65756500006F6C6172000000000000000000000000EE";
                    leftpanewid = "344";
                    leftpanewid_alt = "0";
                    linux_audio_bits = "32";
                    linux_audio_bsize = "512";
                    linux_audio_bufs = "3";
                    linux_audio_nch_in = "2";
                    linux_audio_nch_out = "2";
                    linux_audio_srate = "48000";
                    linux_audio_srateor = "1";
                    linux_auto_pasuspend = "1";
                    linux_disable_pm = "1";
                    linux_ime = "0";
                    linux_mlockall = "0";
                    loudpeak_dbhi = "3.00000000";
                    loudpeak_dblo = "-48.00000000";
                    metadatacol0 = "63";
                    metadatacol1 = "63";
                    metadatacol2 = "223";
                    metadatacol3 = "127";
                    metadatacol4 = "191";
                    metadatascheme = "0";
                    metadatawnd_h = "475";
                    metadatawnd_w = "665";
                    metadatawnd_x = "0";
                    metadatawnd_y = "0";
                    mi_font = "F5FFFFFF000000000000000000000000BC020000000000000302012248656C766574696361204E65756500692053746420420000000000000000000030";
                    midiimport = "0";
                    midiins = "0";
                    midiins_all = "2";
                    midiins_all_h = "0";
                    midiins_all_x = "1";
                    midiins_all_x_h = "0";
                    midiins_cs = "0";
                    midiins_cs_h = "0";
                    midiins_cs_x = "1";
                    midiins_cs_x_h = "0";
                    midiins_h = "0";
                    midiins_nowarn = "0";
                    midiins_nowarn_h = "0";
                    midiins_nowarn_x = "0";
                    midiins_nowarn_x_h = "0";
                    midiins_x = "1";
                    midiins_x_h = "0";
                    midiouts = "0";
                    midiouts_clock = "0";
                    midiouts_clock_h = "0";
                    midiouts_clock_nospp = "0";
                    midiouts_clock_nospp_h = "0";
                    midiouts_clock_nospp_x = "0";
                    midiouts_clock_nospp_x_h = "0";
                    midiouts_clock_x = "0";
                    midiouts_clock_x_h = "0";
                    midiouts_h = "0";
                    midiouts_llmode = "0";
                    midiouts_llmode_h = "0";
                    midiouts_llmode_x = "0";
                    midiouts_llmode_x_h = "0";
                    midiouts_noreset = "0";
                    midiouts_noreset_h = "0";
                    midiouts_noreset_x = "0";
                    midiouts_noreset_x_h = "0";
                    midiouts_nowarn = "0";
                    midiouts_nowarn_h = "0";
                    midiouts_nowarn_x = "0";
                    midiouts_nowarn_x_h = "0";
                    midiouts_x = "0";
                    midiouts_x_h = "0";
                    midioutthread = "0";
                    multiprojopt = "2048";
                    noteswnd_x = "354";
                    noteswnd_y = "386";
                    numrecent = "50";
                    opendlgnewtab = "0";
                    peakscfg_vis = "0";
                    peakscfg_x = "637";
                    peakscfg_y = "531";
                    phase_maxadj = "0.05000000";
                    phasecfg = "32";
                    playresamplemode = "10";
                    popclickconfig = "704 553";
                    popclickfreq = "12700.00000000";
                    popclickrepair = "1033 752";
                    popclicksensitivity = "1.00000000";
                    prefs_eh = "1";
                    prefs_ew = "0";
                    prefs_x = "117";
                    prefs_y = "95";
                    prefspage = "578";
                    prerollmeas = "1.00000000";
                    projauthor = "";
                    projdefhwout = "1 0 -1 0 0 0 -1 . . .";
                    projecttab1 = "";
                    projecttab2 = "/home/rocco/Desktop/REAPER Projects/Production/2026/2. Febuary/Soft Rock (25.02.26)/soft rock thing.rpp";
                    projecttab3 = "/home/rocco/Desktop/REAPER Projects/Mixes/Juice WRLD/4. DRFL/Be Here/Media/Be Here-Mix V1-imported.rpp";
                    projecttabs = "1";
                    projmasternch = "2";
                    projmetrof1 = "1760";
                    projmetrof2 = "880";
                    projmetrof3 = "660";
                    projmetrof4 = "440";
                    projmetrofn1 = "";
                    projmetrofn2 = "";
                    projmetrofn3 = "";
                    projmetrofn4 = "";
                    projmetrofnignore1 = "0";
                    projmetrofnignore2 = "0";
                    projmetrofnignore3 = "0";
                    projmetrofnignore4 = "0";
                    projmetropattern = "169";
                    projmetropattern_h = "0";
                    projmetropatternstr = "ABBB";
                    projrectag = "";
                    projrenderresample = "10";
                    projsaveaspattern = "-Mix V1";
                    projsmpterateuseproj = "1";
                    projsrate = "48000";
                    promptendrec = "0";
                    pspage_last = "0";
                    reascriptout_h = "423";
                    reascriptout_w = "514";
                    reascriptout_x = "158";
                    reascriptout_y = "146";
                    reccfg = "65766177180001CC";
                    reccfg_sz = "7";
                    render_pattern_0 = "$project";
                    render_pattern_1 = "$project 32bit-$sampleratekkHz/$project";
                    render_pattern_2 = "$project $bitdepthbit-$sampleratekkHz/$project";
                    render_pattern_3 = "$project WIP";
                    render_pattern_4 = "$project wada fuck";
                    render_pattern_5 = "$track";
                    renderbsnew = "2048";
                    rendercfg = "65766177180001CC";
                    rendercfg2_sz = "0";
                    rendercfg_sz = "7";
                    renderproc_dy = "-27";
                    renderproc_mh = "-70";
                    renderproc_w = "729";
                    renderprvwvol = "2.63037420";
                    renderwarn_h = "326";
                    renderwarn_w = "619";
                    renderwnd_x = "110";
                    renderwnd_y = "343";
                    replaceitem = "18";
                    routingwnd_vis = "0";
                    rulerlabelspacing = "46";
                    rulerlane0 = "4";
                    rulerlane1 = "8";
                    runafterstop = "6000";
                    runallonstop = "0";
                    saveFlags = "3";
                    saveFlags2 = "0";
                    saveFlags_fmtused = "0";
                    screensetwnd_lasttab = "0";
                    seekmodes = "65529";
                    splash2 = "1";
                    splashfast = "0";
                    sset_save_mask = "0";
                    sset_view_save_mask = "0";
                    tgrp_x = "0";
                    tgrp_y = "0";
                    tl_font = "0E000000000000000000000000000000BC020000000000000302012248656C766574696361204E657565000033372028343337472900000000000000F6";
                    trans_font = "F8FFFFFF000000000000000000000000900100000000000003020122417269616C006768740050726F0063204D656469756D00000000000000000000EF";
                    tsi_flags = "0";
                    tsi_lead = "3";
                    tsi_minnonsil = "100";
                    tsi_minsil = "100";
                    tsi_snappk = "50";
                    tsi_thr = "0.00031623";
                    tsi_thrhyst = "1.00000000";
                    tsi_trail = "3";
                    ui_img = "iconEX Dark.ReaperThemeZip";
                    undownd_h = "399";
                    undownd_vis = "0";
                    undownd_w = "408";
                    undownd_x = "1076";
                    undownd_y = "544";
                    user_font0 = "0E000000000000000000000000000000BC020000000000000302012248656C766574696361204E657565006C6400000000000000000000000000000006";
                    user_font1 = "15000000000000000000000000000000BC020000000000000302012248656C766574696361204E657565006C640000000000000000000000000000000D";
                    user_font10 = "1A000000000000000000000000000000BC020000000000000302012248656C766574696361204E657565006C6400000000000000000000000000000012";
                    user_font11 = "22000000000000000000000000000000BC020000000000000302012248656C766574696361204E657565006C640000000000000000000000000000001A";
                    user_font12 = "F5FFFFFF000000000000000000000000900100000000000003020122417269616C0069007261626963006F6C640000000000000000000000000000003D";
                    user_font13 = "18000000000000000000000000000000BC020000000000000302012248656C766574696361204E657565006C6400000000000000000000000000000010";
                    user_font14 = "24000000000000000000000000000000BC020000000000000302012248656C766574696361204E657565006C640000000000000000000000000000001C";
                    user_font15 = "30000000000000000000000000000000BC020000000000000302012248656C766574696361204E657565006C6400000000000000000000000000000028";
                    user_font2 = "1C000000000000000000000000000000BC020000000000000302012248656C766574696361204E657565006C6400000000000000000000000000000014";
                    user_font3 = "F7FFFFFF00000000000000000000000090010000000000000302012243616C6962726900006E736F6C650053657269660000000000000000000000007D";
                    user_font5 = "12000000000000000000000000000000BC020000000000000302012248656C766574696361204E657565006F6E740064204200472900000000000000C1";
                    user_font6 = "18000000000000000000000000000000BC020000000000000302012248656C766574696361204E657565005300426F6C64000064000000000000000078";
                    user_font7 = "1A000000000000000000000000000000BC020000000000000302012248656C766574696361204E6575650072364E2042006F6C640000000000000000D9";
                    user_font8 = "10000000000000000000000000000000BC020000000000000302012248656C766574696361204E657565006C6400000000000000000000000000000008";
                    user_font9 = "11000000000000000000000000000000BC020000000000000302012248656C766574696361204E657565006C6400000000000000000000000000000009";
                    vgrid = "135172";
                    vzoom3 = "2.00000000";
                    workbufmsex = "200";
                    workthreads = "8";
                    xfadecombh = "0.25000000";
                    xfadeedit = "0";
                    xfadepostroll = "0.50000000";
                    xfadepreroll = "0.50000000";
                    xfadewin = "1.00000000";
                };
                reaper_sexplorer = {
                    NbShortcuts = "6";
                    Search0 = "stomp";
                    Search1 = "rim";
                    Search2 = "bass drum";
                    Search3 = "transition";
                    Search4 = "riser";
                    Shortcut0 = "<Track Templates>";
                    Shortcut1 = "/home/rocco/Desktop/DRUMS/01 ONESHOTS";
                    Shortcut2 = "/home/rocco/Desktop/DRUMS/02 LOOPS";
                    Shortcut3 = "/home/rocco/Desktop/DRUMS/03 TEMP SORTING";
                    Shortcut4 = "/home/rocco/Desktop/DRUMS/04 ARCHIVE";
                    Shortcut5 = "<Project Directory>";
                    autostop = "3";
                    col0 = "501";
                    col1 = "259";
                    col10 = "0";
                    col11 = "0";
                    col12 = "0";
                    col13 = "0";
                    col14 = "0";
                    col15 = "0";
                    col16 = "0";
                    col17 = "0";
                    col18 = "0";
                    col19 = "0";
                    col2 = "0";
                    col20 = "0";
                    col21 = "0";
                    col23 = "0";
                    col24 = "0";
                    col3 = "0";
                    col4 = "0";
                    col5 = "0";
                    col6 = "0";
                    col7 = "0";
                    col8 = "0";
                    col9 = "0";
                    defaction = "2";
                    displayall = "1100";
                    docked = "1";
                    lastdir = "/home/rocco/Desktop/REAPER Projects/Production/2026";
                    layout = "7";
                    peak_height = "93";
                    repeat = "0";
                    search_tags = "-32";
                    shortcut_width = "0";
                    sort = "1";
                    visible = "0";
                    volume = "8361";
                    window_h = "0";
                    window_w = "0";
                    window_x = "0";
                    window_y = "0";
                };
                reaper_video = {
                    bottom = "1140";
                    keep_ar = "1";
                    left = "1286";
                    refresh_ms = "default (default is 10, can specify interval in milliseconds, 1 is fastest)";
                    resize_vidwin = "0";
                    right = "2290";
                    smp = "0";
                    top = "494";
                    visible = "0";
                };
                reasamplomatic = {
                    lastdir = "/home/rocco/Desktop/DRUMS/03 TEMP SORTING/The Kount.part1/The Kount Drums Vol. 2/Kicks";
                };
                reaverb = {
                    lastdir = "/home/rocco/Desktop/DRUMS/00 FAVOURITES/09 OTHER/IR's";
                };
                screensets = {
                    wnd_height = "395";
                    wnd_left = "314";
                    wnd_top = "186";
                    wnd_vis = "0";
                    wnd_width = "524";
                };
                "toolbar:1" = {
                    dock = "1";
                    wnd_height = "72";
                    wnd_left = "0";
                    wnd_top = "89";
                    wnd_vis = "1";
                    wnd_width = "431";
                };
                "toolbar:10" = {
                    dock = "1";
                    wnd_height = "72";
                    wnd_left = "0";
                    wnd_top = "89";
                    wnd_vis = "1";
                    wnd_width = "431";
                };
                "toolbar:13" = {
                    dock = "1";
                    wnd_height = "72";
                    wnd_left = "0";
                    wnd_top = "0";
                    wnd_vis = "0";
                    wnd_width = "431";
                };
                "toolbar:2" = {
                    dock = "1";
                    wnd_height = "72";
                    wnd_left = "0";
                    wnd_top = "89";
                    wnd_vis = "1";
                    wnd_width = "431";
                };
                "toolbar:3" = {
                    dock = "1";
                    wnd_height = "72";
                    wnd_left = "0";
                    wnd_top = "89";
                    wnd_vis = "1";
                    wnd_width = "431";
                };
                "toolbar:4" = {
                    dock = "1";
                    wnd_height = "72";
                    wnd_left = "0";
                    wnd_top = "89";
                    wnd_vis = "1";
                    wnd_width = "431";
                };
                "toolbar:9" = {
                    dock = "1";
                    wnd_height = "72";
                    wnd_left = "0";
                    wnd_top = "89";
                    wnd_vis = "1";
                    wnd_width = "431";
                };
                trackmgr = {
                    wnd_height = "383";
                    wnd_left = "0";
                    wnd_top = "0";
                    wnd_vis = "0";
                    wnd_width = "571";
                };
                verchk = {
                    lastt = "1793181691";
                };
                vkb = {
                    wnd_height = "205";
                    wnd_left = "319";
                    wnd_top = "994";
                    wnd_vis = "0";
                    wnd_width = "950";
                };
                "wave sink defaults" = {
                    default = "65766177180001CC";
                    default_size = "7";
                };
                xfadeedit = {
                    wnd_height = "598";
                    wnd_left = "659";
                    wnd_top = "673";
                    wnd_vis = "0";
                    wnd_width = "1141";
                };
            };
        };
    };
}
