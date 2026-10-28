{ pkgs, inputs, ... }:

# =============================================================================
#  REAPER — DISABLED MODULE.
#  This file is intentionally NOT imported (see ./default.nix in this dir).
#  Full REAPER configuration (preferences, mouse modifiers, docks, window
#  layout — 2,600+ lines) is preserved here verbatim for when it comes back:
#
#  Why it was disabled:
#    * ReaPack package snapshot is missing; start REAPER once before
#      importing packages (the programs.reaper module expects a generated
#      snapshot file that doesn't exist yet).
#    * "Unsupported boolean bitfield value 2: [reaper] tcpalign" — the
#      programs.reaper HM module can't express some bitfield prefs yet.
#
#  How to re-enable:
#    1. Launch REAPER once and let it generate its state (incl. the
#       ReaPack package snapshot).
#    2. Re-apply the tcpalign tweak manually (or drop it) — see the error
#       above; the HM option rejects boolean bitfield value 2.
#    3. Add ./reaper.nix to the imports in ./default.nix and rebuild.
#
#  The commented-out reaper-flake input in ../../..//flake.nix
#  (`# reaper-flake = ...`) is the corresponding disabled flake input.
# =============================================================================

{
  # imports = [
  #   inputs.reaper-flake.homeModules.reaper
  # ];

  # Unsupported boolean bitfield value 2: [reaper] tcpalign
  # ReaPack package snapshot is missing; start REAPER once before importing packages.

  # NOTE: the original file had `# programs.reaper = {` commented out while
  # its body remained uncommented, leaving this block syntactically orphaned
  # (a bare top-level `enable = true`). Re-attached the block so the file is
  # valid, self-correct Nix again. It stays unimported/disabled.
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
          doNotCopyOrMoveMediaFromTheFollowingPaths = [];
          peakCache = {
            alternatePath = "/tmp/rocco/REAPEAKS";
            storeAllInAlternatePath = true;
            useAlternatePathForPaths = "";
          };
        };
        startupSettings = {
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
          searchPaths = [];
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
          searchPaths = ["~/.vst" "~/.vst3"];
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
      sws.enable = true;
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
            name = "ReaSmoothPlayhead";
            url = "https://raw.githubusercontent.com/Sakhnovkrg/ReaSmoothPlayheadReapack/main/index.xml";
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
            name = "Helgoboss Projects";
            url = "https://github.com/helgoboss/reaper-packages/raw/master/index.xml";
            enable = true;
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
          commandId = "RS64c58143c69f93c74347ca8caed894d680cec4a5";
          description = "Custom: solger_ReaLauncher.lua";
          path = "ReaTeam Scripts/Project Properties/solger_ReaLauncher.lua";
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
          commandId = "RS4ba5e9bc506d6139a0f7dc4af57cdd243d4eff2b";
          description = "Custom: nvk_SEARCH - Action.lua";
          path = "nvk-ReaScripts/SEARCH/nvk_SEARCH - Action.lua";
          location = "scripts";
        }
        {
          flags = 4;
          section = 0;
          commandId = "RS01828c4bb9fbb1f10491102cc022de75aab03257";
          description = "Custom: nvk_SEARCH - All.lua";
          path = "nvk-ReaScripts/SEARCH/nvk_SEARCH - All.lua";
          location = "scripts";
        }
        {
          flags = 4;
          section = 0;
          commandId = "RS393cd763c7c6f3e1f9167f6cb115e3160713bcb9";
          description = "Custom: nvk_SEARCH - Chain.lua";
          path = "nvk-ReaScripts/SEARCH/nvk_SEARCH - Chain.lua";
          location = "scripts";
        }
        {
          flags = 4;
          section = 0;
          commandId = "RS02bd9e9ed403129ab99ea8b9b39b47d9a4f7b7e5";
          description = "Custom: nvk_SEARCH - FX.lua";
          path = "nvk-ReaScripts/SEARCH/nvk_SEARCH - FX.lua";
          location = "scripts";
        }
        {
          flags = 4;
          section = 0;
          commandId = "RScaebb36e0c07040b4c5c66578586988368b41d80";
          description = "Custom: nvk_SEARCH - Folder Item.lua";
          path = "nvk-ReaScripts/SEARCH/nvk_SEARCH - Folder Item.lua";
          location = "scripts";
        }
        {
          flags = 4;
          section = 0;
          commandId = "RS8b021877e610117f060776b0f2ff540bd31585eb";
          description = "Custom: nvk_SEARCH - Marker.lua";
          path = "nvk-ReaScripts/SEARCH/nvk_SEARCH - Marker.lua";
          location = "scripts";
        }
        {
          flags = 4;
          section = 0;
          commandId = "RSbb8ba6ecb9b5772c949a87a3198930ad5ef76787";
          description = "Custom: nvk_SEARCH - Project.lua";
          path = "nvk-ReaScripts/SEARCH/nvk_SEARCH - Project.lua";
          location = "scripts";
        }
        {
          flags = 4;
          section = 0;
          commandId = "RS928b64b40a104ad0b0aee7d003345290a867924f";
          description = "Custom: nvk_SEARCH - Region.lua";
          path = "nvk-ReaScripts/SEARCH/nvk_SEARCH - Region.lua";
          location = "scripts";
        }
        {
          flags = 4;
          section = 0;
          commandId = "RS2270eb54db468ad27ae7a1f85cf776fbab4e982e";
          description = "Custom: nvk_SEARCH - Take.lua";
          path = "nvk-ReaScripts/SEARCH/nvk_SEARCH - Take.lua";
          location = "scripts";
        }
        {
          flags = 4;
          section = 0;
          commandId = "RS67b79cba848e5f7f2b284cd38ef9f6cf7ebe95a1";
          description = "Custom: nvk_SEARCH - Track Template.lua";
          path = "nvk-ReaScripts/SEARCH/nvk_SEARCH - Track Template.lua";
          location = "scripts";
        }
        {
          flags = 4;
          section = 0;
          commandId = "RSda4caa8711f8a647b25b935f578c4455b714345f";
          description = "Custom: nvk_SEARCH - Track.lua";
          path = "nvk-ReaScripts/SEARCH/nvk_SEARCH - Track.lua";
          location = "scripts";
        }
        {
          flags = 4;
          section = 0;
          commandId = "RS42ab70fd2ac65e9a003787709bb85f18c36dee52";
          description = "Custom: nvk_SEARCH.lua";
          path = "nvk-ReaScripts/SEARCH/nvk_SEARCH.lua";
          location = "scripts";
        }
        {
          flags = 4;
          section = 0;
          commandId = "RS84f10e582c13cafde4c3e32fffb0f9fe05dd4410";
          description = "Custom: nvk_SHARED - License Manager.lua";
          path = "nvk-ReaScripts/SHARED/nvk_SHARED - License Manager.lua";
          location = "scripts";
        }
        {
          flags = 4;
          section = 0;
          commandId = "RS03db414388bde82cd03c8114f1df8d4e97323a95";
          description = "Custom: nvk_SHARED - Startup Actions - Run.lua";
          path = "nvk-ReaScripts/SHARED/nvk_SHARED - Startup Actions - Run.lua";
          location = "scripts";
        }
        {
          flags = 4;
          section = 0;
          commandId = "RS0c3c5e34fe373341a5b58a28d6de3f7708bcaa91";
          description = "Custom: nvk_SHARED - Startup Actions.lua";
          path = "nvk-ReaScripts/SHARED/nvk_SHARED - Startup Actions.lua";
          location = "scripts";
        }
        {
          flags = 4;
          section = 0;
          commandId = "RS9797bd284a524c4ee3738afa3bde0546a5477389";
          description = "Custom: nvk_SHARED.lua";
          path = "nvk-ReaScripts/SHARED/nvk_SHARED.lua";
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
          section = 32060;
          commandId = "RS7d3c_612b39dab7a6f014f05bc755b356226d707f009b";
          description = "Custom: Lokasenna_Theory Helper.lua";
          path = "ReaTeam Scripts/MIDI Editor/Lokasenna_Theory Helper.lua";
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
          modifierFlags = 25;
          keyCode = 88;
          command = "_SMB_TOGGLE_WINDOW";
          section = 0;
          comment = "Main : Ctrl+Alt+X : OVERRIDE DEFAULT : SMB: Toggle media browser";
        }
        {
          modifierFlags = 17;
          keyCode = 76;
          command = "_RS64c58143c69f93c74347ca8caed894d680cec4a5";
          section = 0;
          comment = "Main : Alt+L : OVERRIDE DEFAULT : Script: solger_ReaLauncher.lua";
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
          x = 10;
          y = 56;
        };
        size = {
          width = 2540;
          height = 1374;
        };
        state = 0;
      };
      mixer = {
        position = {
          x = 0;
          y = 0;
        };
        size = {
          width = 320;
          height = 320;
        };
        visible = false;
        docked = true;
        maximized = false;
      };
      transport = {
        position = {
          x = 0;
          y = 89;
        };
        size = {
          width = 1000;
          height = 36;
        };
        visible = true;
        docked = true;
        dockPosition = 0;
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
  };
}
