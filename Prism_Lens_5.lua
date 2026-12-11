{
	Tools = ordered() {
		Prism_CombineR = ChannelBoolean {
			CtrlWZoom = false,
			Inputs = {
				Background = Input {
					SourceOp = "Prism_StrobeSwitch",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "Prism_Chroma_R",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 385, 676.5 } },
		},
		MediaOut1 = MediaOut {
			Inputs = {
				Index = Input { Value = "0", },
				Input = Input {
					SourceOp = "Prism_Final_Out",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 275, 841.5 } },
		},
		Prism_Final_Out = ChannelBoolean {
			Inputs = {
				ToRed = Input { Value = 4, },
				ToGreen = Input { Value = 4, },
				ToAlpha = Input { Value = 4, },
				Background = Input {
					SourceOp = "Prism_CombineR",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "Prism_Chroma_B",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 275, 775.5 } },
		},
		Prism_Chroma_R = Transform {
			Inputs = {
				Center = Input {
					SourceOp = "Path1",
					Source = "Position",
				},
				Edges = Input { Value = 3, },
				Input = Input {
					SourceOp = "Prism_StrobeSwitch",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 550, 676.5 } },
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
							{ Linear = true, LockY = true, X = 0, Y = 0, RX = -0.00333333333333334, RY = 0.005 },
							{ Linear = true, LockY = true, X = -0.01, Y = 0.015, LX = 0.00333333333333334, LY = -0.005, RX = -0.000666666666666667, RY = 0.001 },
							{ Linear = true, LockY = true, X = -0.012, Y = 0.018, LX = 0.000666666666666667, LY = -0.001, RX = 0.004, RY = -0.00600000000000001 },
							{ Linear = true, LockY = true, X = 0, Y = 0, LX = -0.004, LY = 0.00600000000000001 }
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
				[2] = { 0, RH = { 2.66666666666667, 0.138888888888889 }, Flags = { Linear = true, LockedY = true } },
				[4] = { 0.416666666666667, LH = { 3.33333333333333, 0.277777777777778 }, RH = { 5.33333333333333, 0.444444444444444 }, Flags = { Linear = true, LockedY = true } },
				[8] = { 0.5, LH = { 6.66666666666667, 0.472222222222222 }, RH = { 8.66666666666667, 0.666666666666667 }, Flags = { Linear = true, LockedY = true } },
				[10] = { 1, LH = { 9.33333333333333, 0.833333333333333 }, Flags = { Linear = true, LockedY = true } }
			}
		},
		Prism_Chroma_B = Transform {
			Inputs = {
				Center = Input {
					SourceOp = "Path2",
					Source = "Position",
				},
				Edges = Input { Value = 3, },
				Input = Input {
					SourceOp = "Prism_StrobeSwitch",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 165, 676.5 } },
		},
		Path2 = Path {
			DrawMode = "InsertAndModify",
			CtrlWZoom = false,
			Inputs = {
				Displacement = Input {
					SourceOp = "Path2Displacement",
					Source = "Value",
				},
				PolyLine = Input {
					Value = Polyline {
						Points = {
							{ Linear = true, LockY = true, X = 0, Y = 0, RX = 0.00333333333333334, RY = -0.005 },
							{ Linear = true, LockY = true, X = 0.01, Y = -0.015, LX = -0.00333333333333334, LY = 0.005, RX = 0.000666666666666667, RY = -0.001 },
							{ Linear = true, LockY = true, X = 0.012, Y = -0.018, LX = -0.000666666666666667, LY = 0.001, RX = -0.004, RY = 0.00600000000000001 },
							{ Linear = true, LockY = true, X = 0, Y = 0, LX = 0.004, LY = -0.00600000000000001 }
						}
					},
				}
			},
		},
		Path2Displacement = BezierSpline {
			SplineColor = { Red = 255, Green = 0, Blue = 255 },
			NameSet = true,
			KeyFrames = {
				[2] = { 0, RH = { 2.66666666666667, 0.138888888888889 }, Flags = { Linear = true, LockedY = true } },
				[4] = { 0.416666666666667, LH = { 3.33333333333333, 0.277777777777778 }, RH = { 5.33333333333333, 0.444444444444444 }, Flags = { Linear = true, LockedY = true } },
				[8] = { 0.5, LH = { 6.66666666666667, 0.472222222222222 }, RH = { 8.66666666666667, 0.666666666666667 }, Flags = { Linear = true, LockedY = true } },
				[10] = { 1, LH = { 9.33333333333333, 0.833333333333333 }, Flags = { Linear = true, LockedY = true } }
			}
		},
		Prism_StrobeSwitch = Dissolve {
			Transitions = {
				[0] = "DFTDissolve"
			},
			Inputs = {
				ProcessLayers = Input { Value = FuID { ":All" }, },
				Mix = Input {
					SourceOp = "Prism_StrobeSwitchBackgroundForeground",
					Source = "Value",
				},
				Background = Input {
					SourceOp = "Prism_Cut",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "Prism_WhiteoutBoost",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 165, 511.5 } },
		},
		Prism_StrobeSwitchBackgroundForeground = BezierSpline {
			SplineColor = { Red = 131, Green = 88, Blue = 251 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[2] = { 0, RH = { 2.33333333333333, 0.333333333333333 }, Flags = { Linear = true } },
				[3] = { 1, LH = { 2.66666666666667, 0.666666666666667 }, RH = { 3.33333333333333, 1 }, Flags = { Linear = true } },
				[4] = { 1, LH = { 3.66666666666667, 1 }, RH = { 4.33333333333333, 0.666666666666667 }, Flags = { Linear = true } },
				[5] = { 0, LH = { 4.66666666666667, 0.333333333333333 }, RH = { 5.33333333333333, 0.333333333333333 }, Flags = { Linear = true } },
				[6] = { 1, LH = { 5.66666666666667, 0.666666666666667 }, RH = { 6.33333333333333, 0.666666666666667 }, Flags = { Linear = true } },
				[7] = { 0, LH = { 6.66666666666667, 0.333333333333333 }, RH = { 7.33333333333333, 0.333333333333333 }, Flags = { Linear = true } },
				[8] = { 1, LH = { 7.66666666666667, 0.666666666666667 }, RH = { 8.33333333333333, 1 }, Flags = { Linear = true } },
				[9] = { 1, LH = { 8.66666666666667, 1 }, RH = { 9.33333333333333, 0.666666666666667 }, Flags = { Linear = true } },
				[10] = { 0, LH = { 9.66666666666667, 0.333333333333333 }, Flags = { Linear = true } }
			}
		},
		Prism_Invert = ColorGain {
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
					SourceOp = "Prism_Cut",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { -55, 511.5 } },
		},
		Prism_WhiteoutBoost = ColorCorrector {
			Inputs = {
				MasterRGBContrast = Input { Value = 1.35, },
				MasterRGBGain = Input { Value = 1.25, },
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
					SourceOp = "Prism_Invert",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 55, 577.5 } },
		},
		Prism_Cut = Dissolve {
			Transitions = {
				[0] = "DFTDissolve"
			},
			Inputs = {
				ProcessLayers = Input { Value = FuID { ":All" }, },
				Mix = Input {
					SourceOp = "Prism_CutBackgroundForeground",
					Source = "Value",
				},
				Background = Input {
					SourceOp = "Prism_DirBlur_Out",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "Prism_DirBlur_In",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 55, 412.5 } },
		},
		Prism_CutBackgroundForeground = BezierSpline {
			SplineColor = { Red = 131, Green = 88, Blue = 251 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[7] = { 0, RH = { 7.33333333333333, 0.333333333333333 }, Flags = { Linear = true } },
				[8] = { 1, LH = { 7.66666666666667, 0.666666666666667 }, Flags = { Linear = true } }
			}
		},
		Prism_DirBlur_Out = DirectionalBlur {
			Inputs = {
				Length = Input {
					SourceOp = "Prism_DirBlur_OutLength",
					Source = "Value",
				},
				Angle = Input { Value = 115, },
				Input = Input {
					SourceOp = "Prism_RotOut_Post",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 165, 313.5 } },
		},
		Prism_DirBlur_OutLength = BezierSpline {
			SplineColor = { Red = 141, Green = 167, Blue = 243 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 0, RH = { 0.666666666666667, 0.0833333333333333 }, Flags = { Linear = true } },
				[2] = { 0.25, LH = { 1.33333333333333, 0.166666666666667 }, RH = { 2.66666666666667, 0.35 }, Flags = { Linear = true } },
				[4] = { 0.55, LH = { 3.33333333333333, 0.45 }, RH = { 4.33333333333333, 0.426666666666667 }, Flags = { Linear = true } },
				[5] = { 0.18, LH = { 4.66666666666667, 0.303333333333333 }, RH = { 5.33333333333333, 0.26 }, Flags = { Linear = true } },
				[6] = { 0.42, LH = { 5.66666666666667, 0.34 }, RH = { 6.33333333333333, 0.453333333333333 }, Flags = { Linear = true } },
				[7] = { 0.52, LH = { 6.66666666666667, 0.486666666666667 }, RH = { 7.33333333333333, 0.346666666666667 }, Flags = { Linear = true } },
				[8] = { 0, LH = { 7.66666666666667, 0.173333333333333 }, Flags = { Linear = true } }
			}
		},
		Prism_Stretch_Out = Transform {
			Inputs = {
				Pivot = Input { Value = { 0.5, 0.25 }, },
				UseSizeAndAspect = Input { Value = 0, },
				YSize = Input {
					SourceOp = "Prism_Stretch_OutYSize",
					Source = "Value",
				},
				Edges = Input { Value = 3, },
				Input = Input {
					SourceOp = "Prism_RotOut_Pre",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 165, 181.5 } },
		},
		Prism_Stretch_OutYSize = BezierSpline {
			SplineColor = { Red = 252, Green = 91, Blue = 43 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 1, RH = { 0.666666666666667, 1.11666666666667 }, Flags = { Linear = true } },
				[2] = { 1.35, LH = { 1.33333333333333, 1.23333333333333 }, RH = { 2.66666666666667, 1.6 }, Flags = { Linear = true } },
				[4] = { 2.1, LH = { 3.33333333333333, 1.85 }, RH = { 4.33333333333333, 1.88333333333333 }, Flags = { Linear = true } },
				[5] = { 1.45, LH = { 4.66666666666667, 1.66666666666667 }, RH = { 5.33333333333333, 1.61666666666667 }, Flags = { Linear = true } },
				[6] = { 1.95, LH = { 5.66666666666667, 1.78333333333333 }, RH = { 6.33333333333333, 2.05 }, Flags = { Linear = true } },
				[7] = { 2.25, LH = { 6.66666666666667, 2.15 }, RH = { 7.33333333333333, 1.83333333333333 }, Flags = { Linear = true } },
				[8] = { 1, LH = { 7.66666666666667, 1.41666666666667 }, Flags = { Linear = true } }
			}
		},
		Prism_DirBlur_In = DirectionalBlur {
			Inputs = {
				Length = Input {
					SourceOp = "Prism_DirBlur_InLength",
					Source = "Value",
				},
				Angle = Input { Value = 115, },
				Input = Input {
					SourceOp = "Prism_RotIn_Post",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { -55, 313.5 } },
		},
		Prism_DirBlur_InLength = BezierSpline {
			SplineColor = { Red = 141, Green = 167, Blue = 243 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[8] = { 0.42, RH = { 8.33333333333333, 0.353333333333333 }, Flags = { Linear = true } },
				[9] = { 0.22, LH = { 8.66666666666667, 0.286666666666667 }, RH = { 9.33333333333333, 0.146666666666667 }, Flags = { Linear = true } },
				[10] = { 0, LH = { 9.66666666666667, 0.0733333333333333 }, RH = { 10.6666666666667, 0 }, Flags = { Linear = true } },
				[12] = { 0, LH = { 11.3333333333333, 0 }, Flags = { Linear = true } }
			}
		},
		Prism_RotOut_Post = Transform {
			Inputs = {
				Angle = Input { Value = 25, },
				Edges = Input { Value = 3, },
				Input = Input {
					SourceOp = "Prism_Stretch_Out",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 165, 247.5 } },
		},
		Prism_RotIn_Post = Transform {
			Inputs = {
				Angle = Input { Value = 25, },
				Edges = Input { Value = 3, },
				Input = Input {
					SourceOp = "Prism_Stretch_In",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { -55, 247.5 } },
		},
		Prism_RotOut_Pre = Transform {
			Inputs = {
				Angle = Input { Value = -25, },
				Edges = Input { Value = 3, },
				EffectMask = Input {
					SourceOp = "MediaIn1",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 165, 115.5 } },
		},
		Prism_Stretch_In = Transform {
			Inputs = {
				Pivot = Input { Value = { 0.5, 0.72 }, },
				UseSizeAndAspect = Input { Value = 0, },
				YSize = Input {
					SourceOp = "Prism_Stretch_InYSize",
					Source = "Value",
				},
				Edges = Input { Value = 3, },
				Input = Input {
					SourceOp = "Prism_RotIn_Pre",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { -55, 181.5 } },
		},
		Prism_Stretch_InYSize = BezierSpline {
			SplineColor = { Red = 252, Green = 91, Blue = 43 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[8] = { 1.85, RH = { 8.33333333333333, 1.7 }, Flags = { Linear = true } },
				[9] = { 1.4, LH = { 8.66666666666667, 1.55 }, RH = { 9.33333333333333, 1.26666666666667 }, Flags = { Linear = true } },
				[10] = { 1, LH = { 9.66666666666667, 1.13333333333333 }, RH = { 10.6666666666667, 1 }, Flags = { Linear = true } },
				[12] = { 1, LH = { 11.3333333333333, 1 }, Flags = { Linear = true } }
			}
		},
		Prism_RotIn_Pre = Transform {
			Inputs = {
				Angle = Input { Value = -25, },
				Edges = Input { Value = 3, },
				Input = Input {
					SourceOp = "MediaIn1",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { -55, 115.5 } },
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
					MEDIA_MARK_OUT = 11,
					MEDIA_NAME = "Adjustment Clip",
					MEDIA_NUM_FRAMES = 12,
					MEDIA_PAR = 1,
					MEDIA_SRC_FRAME_RATE = 24,
					MEDIA_START_FRAME = 0,
					MEDIA_WIDTH = 1920,
				},
			},
			Inputs = {
				GlobalOut = Input { Value = 11, },
				AudioTrack = Input { Value = FuID { "Timeline Audio" }, },
				Layer = Input { Value = "0", },
				ClipTimeEnd = Input { Value = 11, },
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
			ViewInfo = OperatorInfo { Pos = { 55, 49.5 } },
			Version = 1
		},
		Left = AudioDisplay {
		},
		Right = AudioDisplay {
			CtrlWZoom = false,
		}
	}
}