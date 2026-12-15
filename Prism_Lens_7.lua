{
	Tools = ordered() {
		XRayStreak_BlurOut = DirectionalBlur {
			Inputs = {
				Length = Input {
					SourceOp = "XRayStreak_BlurOutLength",
					Source = "Value",
				},
				Angle = Input {
					SourceOp = "XRayStreak_BlurOutAngle",
					Source = "Value",
				},
				Input = Input {
					SourceOp = "XRayStreak_TrOut",
					Source = "Output",
				},
				EffectMask = Input {
					SourceOp = "XRayStreak_SubjectKeep",
					Source = "Mask",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 495, 181.5 } },
		},
		XRayStreak_BlurOutLength = BezierSpline {
			SplineColor = { Red = 141, Green = 167, Blue = 243 },
			NameSet = true,
			KeyFrames = {
				[0] = { 0, RH = { 0.666666666666667, 0.106666666666667 }, Flags = { Linear = true } },
				[2] = { 0.32, LH = { 1.33333333333333, 0.213333333333333 }, RH = { 3, 0.42 }, Flags = { Linear = true } },
				[5] = { 0.62, LH = { 4, 0.52 }, RH = { 5.33333333333333, 0.573333333333333 }, Flags = { Linear = true } },
				[6] = { 0.48, LH = { 5.66666666666667, 0.526666666666667 }, RH = { 6.33333333333333, 0.546666666666667 }, Flags = { Linear = true } },
				[7] = { 0.68, LH = { 6.66666666666667, 0.613333333333333 }, RH = { 9, 0.453333333333333 }, Flags = { Linear = true } },
				[13] = { 0, LH = { 11, 0.226666666666667 }, Flags = { Linear = true } }
			}
		},
		XRayStreak_BlurOutAngle = BezierSpline {
			SplineColor = { Red = 14, Green = 221, Blue = 144 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 180, RH = { 1.66666666666667, 180 }, Flags = { Linear = true } },
				[5] = { 180, LH = { 3.33333333333333, 180 }, RH = { 5.33333333333333, 120 }, Flags = { Linear = true } },
				[6] = { 0, LH = { 5.66666666666667, 60 }, RH = { 6.33333333333333, 0 }, Flags = { Linear = true } },
				[7] = { 0, LH = { 6.66666666666667, 0 }, RH = { 9, 0 }, Flags = { Linear = true } },
				[13] = { 0, LH = { 11, 0 }, Flags = { Linear = true } }
			}
		},
		XRayStreak_SubjectKeep = EllipseMask {
			CtrlWZoom = false,
			Inputs = {
				Filter = Input { Value = FuID { "Fast Gaussian" }, },
				SoftEdge = Input { Value = 0.18, },
				MaskWidth = Input { Value = 1920, },
				MaskHeight = Input { Value = 1080, },
				PixelAspect = Input { Value = { 1, 1 }, },
				UseFrameFormatSettings = Input { Value = 1, },
				ClippingMode = Input { Value = FuID { "None" }, },
				Center = Input {
					SourceOp = "Path1",
					Source = "Position",
				},
				Width = Input { Value = 0.42, },
				Height = Input { Value = 0.72, }
			},
			ViewInfo = OperatorInfo { Pos = { 385, 148.5 } },
		},
		Path1 = Path {
			DrawMode = "InsertAndModify",
			Inputs = {
				Displacement = Input {
					SourceOp = "Path1Displacement",
					Source = "Value",
				},
				PolyLine = Input {
					Value = Polyline {
						Points = {
							{ Linear = true, LockY = true, X = 0.32, Y = 0, RX = -0.113333333333333, RY = 0 },
							{ Linear = true, LockY = true, X = -0.02, Y = 0, LX = 0.113333333333333, LY = 0, RX = -0.117333333333333, RY = 0 },
							{ Linear = true, LockY = true, X = -0.372, Y = 0, LX = 0.117333333333333, LY = 0, RX = 0.271333333333333, RY = 0 },
							{ Linear = true, LockY = true, X = 0.442, Y = 0, LX = -0.271333333333333, LY = 0 }
						}
					},
				}
			},
		},
		Path1Displacement = BezierSpline {
			SplineColor = { Red = 255, Green = 0, Blue = 255 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 0, RH = { 1.66666666666667, 0 }, Flags = { StepIn = true, LockedY = true } },
				[5] = { 0.225763612217796, LH = { 5, 0.150509074811864 }, RH = { 6, 0.225763612217796 }, Flags = { StepIn = true, LockedY = true } },
				[8] = { 0.459495351925631, LH = { 8, 0.381584772023019 }, RH = { 9.66666666666667, 0.459495351925631 }, Flags = { StepIn = true, LockedY = true } },
				[13] = { 1, LH = { 13, 0.81983178397521 }, Flags = { StepIn = true, LockedY = true } }
			}
		},
		XRayStreak_TrOut = Transform {
			Inputs = {
				Center = Input {
					SourceOp = "Path2",
					Source = "Position",
				},
				Edges = Input { Value = 3, },
				Input = Input {
					SourceOp = "MediaIn1",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 495, 115.5 } },
		},
		Path2 = Path {
			DrawMode = "InsertAndModify",
			Inputs = {
				Displacement = Input {
					SourceOp = "Path2Displacement",
					Source = "Value",
				},
				PolyLine = Input {
					Value = Polyline {
						Points = {
							{ Linear = true, LockY = true, X = 0, Y = 0, RX = -0.01, RY = 0 },
							{ Linear = true, LockY = true, X = -0.03, Y = 0, LX = 0.01, LY = 0, RX = -0.00666666666666665, RY = 0 },
							{ Linear = true, LockY = true, X = -0.05, Y = 0, LX = 0.00666666666666665, LY = 0, RX = 0.0366666666666667, RY = 0 },
							{ Linear = true, LockY = true, X = 0.0600000000000001, Y = 0, LX = -0.0366666666666667, LY = 0, RX = -0.02, RY = 0 },
							{ Linear = true, LockY = true, X = 0, Y = 0, LX = 0.02, LY = 0 }
						}
					},
				}
			},
		},
		Path2Displacement = BezierSpline {
			SplineColor = { Red = 255, Green = 0, Blue = 255 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 0, RH = { 1, 0.0454545454545455 }, Flags = { Linear = true, LockedY = true } },
				[3] = { 0.136363636363636, LH = { 2, 0.090909090909091 }, RH = { 3.66666666666667, 0.166666666666667 }, Flags = { Linear = true, LockedY = true } },
				[5] = { 0.227272727272727, LH = { 4.33333333333333, 0.196969696969697 }, RH = { 5.66666666666667, 0.393939393939394 }, Flags = { Linear = true, LockedY = true } },
				[7] = { 0.727272727272727, LH = { 6.33333333333333, 0.56060606060606 }, RH = { 9, 0.818181818181818 }, Flags = { Linear = true, LockedY = true } },
				[13] = { 1, LH = { 11, 0.909090909090909 }, Flags = { Linear = true, LockedY = true } }
			}
		},
		XRayStreak_LiquidWarp = Displace {
			Inputs = {
				XOffset = Input { Value = -0.5, },
				XRefraction = Input {
					SourceOp = "XRayStreak_LiquidWarpXRefraction",
					Source = "Value",
				},
				YOffset = Input { Value = -0.5, },
				YRefraction = Input {
					SourceOp = "XRayStreak_LiquidWarpYRefraction",
					Source = "Value",
				},
				Input = Input {
					SourceOp = "XRayStreak_Cut",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "XRayStreak_RibbonMap",
					Source = "Output",
				},
				EffectMask = Input {
					SourceOp = "XRayStreak_SubjectKeep",
					Source = "Mask",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 440, 313.5 } },
		},
		XRayStreak_LiquidWarpXRefraction = BezierSpline {
			SplineColor = { Red = 251, Green = 59, Blue = 28 },
			NameSet = true,
			KeyFrames = {
				[0] = { 0, RH = { 1.66666666666667, -0.03 }, Flags = { Linear = true } },
				[5] = { -0.09, LH = { 3.33333333333333, -0.06 }, RH = { 5.66666666666667, -0.0233333333333333 }, Flags = { Linear = true } },
				[7] = { 0.11, LH = { 6.33333333333333, 0.0433333333333333 }, RH = { 7.33333333333333, 0.103333333333333 }, Flags = { Linear = true } },
				[8] = { 0.09, LH = { 7.66666666666667, 0.0966666666666667 }, RH = { 9, 0.06 }, Flags = { Linear = true } },
				[11] = { 0, LH = { 10, 0.03 }, RH = { 11.6666666666667, 0 }, Flags = { Linear = true } },
				[13] = { 0, LH = { 12.3333333333333, 0 }, Flags = { Linear = true } }
			}
		},
		XRayStreak_LiquidWarpYRefraction = BezierSpline {
			SplineColor = { Red = 252, Green = 131, Blue = 27 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 0, RH = { 1.66666666666667, 0.00833333333333333 }, Flags = { Linear = true } },
				[5] = { 0.025, LH = { 3.33333333333333, 0.0166666666666667 }, RH = { 6, 0.00833333333333333 }, Flags = { Linear = true } },
				[8] = { -0.025, LH = { 7, -0.00833333333333333 }, RH = { 9, -0.0166666666666667 }, Flags = { Linear = true } },
				[11] = { 0, LH = { 10, -0.00833333333333333 }, RH = { 11.6666666666667, 0 }, Flags = { Linear = true } },
				[13] = { 0, LH = { 12.3333333333333, 0 }, Flags = { Linear = true } }
			}
		},
		XRayStreak_Invert = ColorGain {
			Inputs = {
				GainRed = Input { Value = -1, },
				GainGreen = Input { Value = -1, },
				GainBlue = Input { Value = -1, },
				LiftRed = Input { Value = 1, },
				LiftGreen = Input { Value = 1, },
				LiftBlue = Input { Value = 1, },
				ColorRanges = Input {
					Value = ColorCurves {
						Curves = {
							{
								Points = {
									{ 0, 1 },
									{ 0.125, 0.75 },
									{ 0.375, 0.25 },
									{ 0.5, 0 }
								}
							},
							{
								Points = {
									{ 0.5, 0 },
									{ 0.625, 0.25 },
									{ 0.875, 0.75 },
									{ 1, 1 }
								}
							}
						}
					},
				},
				Input = Input {
					SourceOp = "XRayStreak_LiquidWarp",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 605, 247.5 } },
		},
		XRayStreak_Cut = Dissolve {
			Transitions = {
				[0] = "DFTDissolve"
			},
			Inputs = {
				ProcessLayers = Input { Value = FuID { ":All" }, },
				Mix = Input {
					SourceOp = "XRayStreak_CutBackgroundForeground",
					Source = "Value",
				},
				Background = Input {
					SourceOp = "XRayStreak_BlurOut",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "XRayStreak_BlurIn",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 275, 313.5 } },
		},
		XRayStreak_CutBackgroundForeground = BezierSpline {
			SplineColor = { Red = 131, Green = 88, Blue = 251 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[7] = { 0, RH = { 7.33333333333333, 0.333333333333333 }, Flags = { Linear = true } },
				[8] = { 1, LH = { 7.66666666666667, 0.666666666666667 }, RH = { 9.66666666666667, 1 }, Flags = { Linear = true } },
				[13] = { 1, LH = { 11.3333333333333, 1 }, Flags = { Linear = true } }
			}
		},
		XRayStreak_CobaltGrade = ColorCorrector {
			Inputs = {
				WheelTintAngle1 = Input { Value = 0.56, },
				WheelTintLength1 = Input { Value = 0.24, },
				MasterRGBContrast = Input { Value = 1.38, },
				MasterRGBGain = Input { Value = 1.22, },
				ShadowsRGBGain = Input { Value = 0.85, },
				ColorRanges = Input {
					Value = ColorCurves {
						Curves = {
							{
								Points = {
									{ 0, 1 },
									{ 0.4, 0.2 },
									{ 0.6, 0 },
									{ 1, 0 }
								}
							},
							{
								Points = {
									{ 0, 0 },
									{ 0.4, 0 },
									{ 0.6, 0.2 },
									{ 1, 1 }
								}
							}
						}
					},
				},
				HistogramIgnoreTransparent = Input { Value = 1, },
				Input = Input {
					SourceOp = "XRayStreak_Invert",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 770, 247.5 } },
		},
		XRayStreak_XRaySwitch = Dissolve {
			Transitions = {
				[0] = "DFTDissolve"
			},
			Inputs = {
				ProcessLayers = Input { Value = FuID { ":All" }, },
				Mix = Input {
					SourceOp = "XRayStreak_XRaySwitchBackgroundForeground",
					Source = "Value",
				},
				Background = Input {
					SourceOp = "XRayStreak_LiquidWarp",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "XRayStreak_CobaltGrade",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 660, 313.5 } },
		},
		XRayStreak_XRaySwitchBackgroundForeground = BezierSpline {
			SplineColor = { Red = 131, Green = 88, Blue = 251 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[3] = { 0, RH = { 3.33333333333333, 0.333333333333333 }, Flags = { Linear = true } },
				[4] = { 1, LH = { 3.66666666666667, 0.666666666666667 }, RH = { 5.66666666666667, 1 }, Flags = { Linear = true } },
				[9] = { 1, LH = { 7.33333333333333, 1 }, RH = { 9.33333333333333, 0.666666666666667 }, Flags = { Linear = true } },
				[10] = { 0, LH = { 9.66666666666667, 0.333333333333333 }, RH = { 11, 0.333333333333333 }, Flags = { Linear = true } },
				[13] = { 1, LH = { 12, 0.666666666666667 }, Flags = { Linear = true } }
			}
		},
		XRayStreak_RibbonMap = FastNoise {
			Inputs = {
				GlobalOut = Input { Value = 16, },
				Width = Input { Value = 1920, },
				Height = Input { Value = 1080, },
				UseFrameFormatSettings = Input { Value = 1, },
				["Gamut.SLogVersion"] = Input { Value = FuID { "SLog2" }, },
				Detail = Input { Value = 1.5, },
				Contrast = Input { Value = 3.2, },
				XScale = Input { Value = 0.55, },
				YScale = Input { Value = 14, },
				SeetheRate = Input { Value = 1.2, }
			},
			ViewInfo = OperatorInfo { Pos = { 440, 379.5 } },
		},
		MediaOut1 = MediaOut {
			Inputs = {
				Index = Input { Value = "0", },
				Input = Input {
					SourceOp = "XRayStreak_Final_Out",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 660, 478.5 } },
		},
		XRayStreak_Final_Out = SoftGlow {
			Inputs = {
				Filter = Input { Value = FuID { "Fast Gaussian" }, },
				Threshold = Input { Value = 0.65, },
				Gain = Input {
					SourceOp = "XRayStreak_Final_OutGain",
					Source = "Value",
				},
				Input = Input {
					SourceOp = "XRayStreak_XRaySwitch",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 660, 412.5 } },
		},
		XRayStreak_Final_OutGain = BezierSpline {
			SplineColor = { Red = 104, Green = 144, Blue = 233 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[3] = { 0, RH = { 3.66666666666667, 0.15 }, Flags = { Linear = true } },
				[5] = { 0.45, LH = { 4.33333333333333, 0.3 }, RH = { 6, 0.483333333333333 }, Flags = { Linear = true } },
				[8] = { 0.55, LH = { 7, 0.516666666666667 }, RH = { 9, 0.366666666666667 }, Flags = { Linear = true } },
				[11] = { 0, LH = { 10, 0.183333333333333 }, RH = { 11.6666666666667, 0.666666666666667 }, Flags = { Linear = true } },
				[13] = { 2, LH = { 12.3333333333333, 1.33333333333333 }, Flags = { Linear = true } }
			}
		},
		MediaIn1 = MediaIn {
			ExtentSet = true,
			CustomData = {
				MediaProps = {
					MEDIA_AUDIO_TRACKS_DESC = {
						{
							MEDIA_AUDIO_BIT_DEPTH = 32,
							MEDIA_AUDIO_FRAME_RATE = 24,
							MEDIA_AUDIO_NUM_CHANNELS = 2,
							MEDIA_AUDIO_SAMPLE_RATE = 48000,
							MEDIA_AUDIO_START_TIME = 0,
							MEDIA_AUDIO_TRACK_ID = "Timeline Audio",
							MEDIA_AUDIO_TRACK_NAME = "Timeline Audio [test]"
						}
					},
					MEDIA_AUDIO_TRACKS_NUM = 1,
					MEDIA_HAS_AUDIO = true,
					MEDIA_HEIGHT = 1080,
					MEDIA_ID = "",
					MEDIA_IS_SOURCE_RES = false,
					MEDIA_MARK_IN = 0,
					MEDIA_MARK_OUT = 16,
					MEDIA_NAME = "Adjustment Clip",
					MEDIA_NUM_FRAMES = 17,
					MEDIA_PAR = 1,
					MEDIA_SRC_FRAME_RATE = 24,
					MEDIA_START_FRAME = 0,
					MEDIA_WIDTH = 1920,
				},
			},
			Inputs = {
				GlobalOut = Input { Value = 16, },
				AudioTrack = Input { Value = FuID { "Timeline Audio" }, },
				Layer = Input { Value = "0", },
				ClipTimeEnd = Input { Value = 16, },
				["Gamut.SLogVersion"] = Input { Value = FuID { "SLog2" }, },
				DeepOutputMode = Input {
					Value = 0,
					Disabled = true,
				},
				LeftAudio = Input {
					SourceOp = "Left",
					Source = "Data",
				},
				RightAudio = Input {
					SourceOp = "Right",
					Source = "Data",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 385, 16.5 } },
			Version = 1
		},
		Left = AudioDisplay {
		},
		Right = AudioDisplay {
			CtrlWZoom = false,
		},
		XRayStreak_TrIn = Transform {
			Inputs = {
				Center = Input {
					SourceOp = "Path3",
					Source = "Position",
				},
				Edges = Input { Value = 3, },
				Input = Input {
					SourceOp = "MediaIn1",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 275, 115.5 } },
		},
		Path3 = Path {
			DrawMode = "InsertAndModify",
			CtrlWZoom = false,
			Inputs = {
				Displacement = Input {
					SourceOp = "Path3Displacement",
					Source = "Value",
				},
				PolyLine = Input {
					Value = Polyline {
						Points = {
							{ Linear = true, LockY = true, X = -0.06, Y = 0, RX = 0.0233333333333333, RY = 0 },
							{ Linear = true, LockY = true, X = 0.01, Y = 0, LX = -0.0233333333333333, LY = 0, RX = -0.00333333333333334, RY = 0 },
							{ Linear = true, LockY = true, X = 0, Y = 0, LX = 0.00333333333333334, LY = 0, RX = 0, RY = 0 },
							{ Linear = true, LockY = true, X = 0, Y = 0, LX = 0, LY = 0 }
						}
					},
				}
			},
		},
		Path3Displacement = BezierSpline {
			SplineColor = { Red = 255, Green = 0, Blue = 255 },
			NameSet = true,
			KeyFrames = {
				[8] = { 0, RH = { 8.66666666666667, 0.291666666666667 }, Flags = { Linear = true, LockedY = true } },
				[10] = { 0.875, LH = { 9.33333333333333, 0.583333333333333 }, RH = { 10.6666666666667, 0.916666666666667 }, Flags = { Linear = true, LockedY = true } },
				[12] = { 1, LH = { 11.3333333333333, 0.958333333333333 }, RH = { 12.3333333333333, 1 }, Flags = { Linear = true, LockedY = true } },
				[13] = { 1, LH = { 12.6666666666667, 1 }, Flags = { Linear = true, LockedY = true } }
			}
		},
		XRayStreak_BlurIn = DirectionalBlur {
			Inputs = {
				Length = Input {
					SourceOp = "XRayStreak_BlurInLength",
					Source = "Value",
				},
				Input = Input {
					SourceOp = "XRayStreak_TrIn",
					Source = "Output",
				},
				EffectMask = Input {
					SourceOp = "XRayStreak_SubjectKeep",
					Source = "Mask",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 275, 181.5 } },
		},
		XRayStreak_BlurInLength = BezierSpline {
			SplineColor = { Red = 141, Green = 167, Blue = 243 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[8] = { 0.55, RH = { 8.66666666666667, 0.446666666666667 }, Flags = { Linear = true } },
				[10] = { 0.24, LH = { 9.33333333333333, 0.343333333333333 }, RH = { 10.6666666666667, 0.16 }, Flags = { Linear = true } },
				[12] = { 0, LH = { 11.3333333333333, 0.08 }, RH = { 12.3333333333333, 0 }, Flags = { Linear = true } },
				[13] = { 0, LH = { 12.6666666666667, 0 }, Flags = { Linear = true } }
			}
		}
	}
}