{
	Tools = ordered() {
		MediaOut1 = MediaOut {
			CtrlWZoom = false,
			Inputs = {
				Index = Input { Value = "0", },
				Input = Input {
					SourceOp = "WhipNeg_Final_Out",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 880, 610.5 } },
		},
		WhipNeg_Final_Out = ChannelBoolean {
			Inputs = {
				ToRed = Input { Value = 4, },
				ToGreen = Input { Value = 4, },
				ToAlpha = Input { Value = 4, },
				Background = Input {
					SourceOp = "WhipNeg_CombineR",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "WhipNeg_Chroma_B",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 880, 544.5 } },
		},
		WhipNeg_Chroma_R = Transform {
			Inputs = {
				Center = Input {
					SourceOp = "Path3",
					Source = "Position",
				},
				Edges = Input { Value = 3, },
				Input = Input {
					SourceOp = "WhipNeg_StrobeSwitch",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 1045, 478.5 } },
		},
		Path3 = Path {
			DrawMode = "InsertAndModify",
			Inputs = {
				Displacement = Input {
					SourceOp = "Path3Displacement",
					Source = "Value",
				},
				PolyLine = Input {
					Value = Polyline {
						Points = {
							{ Linear = true, LockY = true, X = 0, Y = 0, RX = 0, RY = 0 },
							{ Linear = true, LockY = true, X = 0, Y = 0, LX = -0, LY = -0, RX = -0.00466666666666667, RY = 0 },
							{ Linear = true, LockY = true, X = -0.014, Y = 0, LX = 0.00466666666666667, LY = -0, RX = -0.000666666666666667, RY = 0 },
							{ Linear = true, LockY = true, X = -0.016, Y = 0, LX = 0.000666666666666667, LY = -0, RX = 0.00533333333333334, RY = 0 },
							{ Linear = true, LockY = true, X = 0, Y = 0, LX = -0.00533333333333334, LY = -0 }
						}
					},
				}
			},
		},
		Path3Displacement = BezierSpline {
			SplineColor = { Red = 255, Green = 0, Blue = 255 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 0, RH = { 0.666666666666667, 0 }, Flags = { LockedY = true } },
				[2] = { 0, LH = { 1.33333333333333, 0 }, RH = { 3.33333333333333, 0.145833333333333 }, Flags = { Linear = true, LockedY = true } },
				[6] = { 0.4375, LH = { 4.66666666666667, 0.291666666666667 }, RH = { 7, 0.458333333333333 }, Flags = { Linear = true, LockedY = true } },
				[9] = { 0.5, LH = { 8, 0.479166666666667 }, RH = { 10, 0.666666666666667 }, Flags = { Linear = true, LockedY = true } },
				[12] = { 1, LH = { 11, 0.833333333333333 }, Flags = { Linear = true, LockedY = true } }
			}
		},
		WhipNeg_CombineR = ChannelBoolean {
			Inputs = {
				Background = Input {
					SourceOp = "WhipNeg_StrobeSwitch",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "WhipNeg_Chroma_R",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 880, 478.5 } },
		},
		WhipNeg_Chroma_B = Transform {
			Inputs = {
				Center = Input {
					SourceOp = "Path4",
					Source = "Position",
				},
				Edges = Input { Value = 3, },
				Input = Input {
					SourceOp = "WhipNeg_StrobeSwitch",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 715, 478.5 } },
		},
		Path4 = Path {
			DrawMode = "InsertAndModify",
			CtrlWZoom = false,
			Inputs = {
				Displacement = Input {
					SourceOp = "Path4Displacement",
					Source = "Value",
				},
				PolyLine = Input {
					Value = Polyline {
						Points = {
							{ Linear = true, LockY = true, X = 0, Y = 0, RX = 0, RY = 0 },
							{ Linear = true, LockY = true, X = 0, Y = 0, LX = -0, LY = -0, RX = 0.00466666666666667, RY = 0 },
							{ Linear = true, LockY = true, X = 0.014, Y = 0, LX = -0.00466666666666667, LY = -0, RX = 0.000666666666666667, RY = 0 },
							{ Linear = true, LockY = true, X = 0.016, Y = 0, LX = -0.000666666666666667, LY = -0, RX = -0.00533333333333334, RY = 0 },
							{ Linear = true, LockY = true, X = 0, Y = 0, LX = 0.00533333333333334, LY = -0 }
						}
					},
				}
			},
		},
		Path4Displacement = BezierSpline {
			SplineColor = { Red = 255, Green = 0, Blue = 255 },
			NameSet = true,
			KeyFrames = {
				[0] = { 0, RH = { 0.666666666666667, 0 }, Flags = { LockedY = true } },
				[2] = { 0, LH = { 1.33333333333333, 0 }, RH = { 3.33333333333333, 0.145833333333333 }, Flags = { Linear = true, LockedY = true } },
				[6] = { 0.4375, LH = { 4.66666666666667, 0.291666666666667 }, RH = { 7, 0.458333333333333 }, Flags = { Linear = true, LockedY = true } },
				[9] = { 0.5, LH = { 8, 0.479166666666667 }, RH = { 10, 0.666666666666667 }, Flags = { Linear = true, LockedY = true } },
				[12] = { 1, LH = { 11, 0.833333333333333 }, Flags = { Linear = true, LockedY = true } }
			}
		},
		WhipNeg_StrobeSwitch = Dissolve {
			Transitions = {
				[0] = "DFTDissolve"
			},
			Inputs = {
				ProcessLayers = Input { Value = FuID { ":All" }, },
				Mix = Input {
					SourceOp = "WhipNeg_StrobeSwitchBackgroundForeground",
					Source = "Value",
				},
				Background = Input {
					SourceOp = "WhipNeg_Cut",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "WhipNeg_SolarizeFlash",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 880, 379.5 } },
		},
		WhipNeg_StrobeSwitchBackgroundForeground = BezierSpline {
			SplineColor = { Red = 131, Green = 88, Blue = 251 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 1, RH = { 1.66666666666667, 0.666666666666667 }, Flags = { Linear = true } },
				[5] = { 0, LH = { 3.33333333333333, 0.333333333333333 }, RH = { 5.33333333333333, 0.333333333333333 }, Flags = { Linear = true } },
				[6] = { 1, LH = { 5.66666666666667, 0.666666666666667 }, RH = { 6.33333333333333, 0.666666666666667 }, Flags = { Linear = true } },
				[7] = { 0, LH = { 6.66666666666667, 0.333333333333333 }, RH = { 7.33333333333333, 0.333333333333333 }, Flags = { Linear = true } },
				[8] = { 1, LH = { 7.66666666666667, 0.666666666666667 }, RH = { 8.33333333333333, 1 }, Flags = { Linear = true } },
				[9] = { 1, LH = { 8.66666666666667, 1 }, RH = { 9.66666666666667, 1 }, Flags = { Linear = true } },
				[11] = { 1, LH = { 10.3333333333333, 1 }, RH = { 11.3333333333333, 0.666666666666667 }, Flags = { Linear = true } },
				[12] = { 0, LH = { 11.6666666666667, 0.333333333333333 }, Flags = { Linear = true } }
			}
		},
		WhipNeg_SolarizeFlash = ColorCorrector {
			Inputs = {
				MasterRGBContrast = Input { Value = 1.3, },
				MasterRGBGain = Input { Value = 1.28, },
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
					SourceOp = "WhipNeg_Invert",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 660, 379.5 } },
		},
		WhipNeg_Invert = ColorGain {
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
					SourceOp = "WhipNeg_Cut",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 660, 313.5 } },
		},
		WhipNeg_Cut = Dissolve {
			Transitions = {
				[0] = "DFTDissolve"
			},
			Inputs = {
				ProcessLayers = Input { Value = FuID { ":All" }, },
				Mix = Input {
					SourceOp = "WhipNeg_CutBackgroundForeground",
					Source = "Value",
				},
				Background = Input {
					SourceOp = "WhipNeg_DirBlur_Out",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "WhipNeg_DirBlur_In",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 770, 181.5 } },
		},
		WhipNeg_CutBackgroundForeground = BezierSpline {
			SplineColor = { Red = 131, Green = 88, Blue = 251 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 1, RH = { 2.66666666666667, 0.666666666666667 }, Flags = { Linear = true } },
				[8] = { 0, LH = { 5.33333333333333, 0.333333333333333 }, RH = { 8.33333333333333, 0.333333333333333 }, Flags = { Linear = true } },
				[9] = { 1, LH = { 8.66666666666667, 0.666666666666667 }, Flags = { Linear = true } }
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
			ViewInfo = OperatorInfo { Pos = { 770, -148.5 } },
			Version = 1
		},
		Left = AudioDisplay {
		},
		Right = AudioDisplay {
			CtrlWZoom = false,
		},
		WhipNeg_Transform_Out = Transform {
			Inputs = {
				Center = Input {
					SourceOp = "Path1",
					Source = "Position",
				},
				Size = Input {
					SourceOp = "WhipNeg_Transform_OutSize",
					Source = "Value",
				},
				Edges = Input { Value = 3, },
				Input = Input {
					SourceOp = "MediaIn1",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 880, -16.5 } },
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
							{ Linear = true, LockY = true, X = 0, Y = 0, RX = 0, RY = 0 },
							{ Linear = true, LockY = true, X = 0, Y = 0, LX = -0, LY = -0, RX = -0.02, RY = 0 },
							{ Linear = true, LockY = true, X = -0.06, Y = 0, LX = 0.02, LY = -0, RX = -0.01, RY = 0 },
							{ Linear = true, LockY = true, X = -0.09, Y = 0, LX = 0.01, LY = -0, RX = 0.00666666666666667, RY = 0 },
							{ Linear = true, LockY = true, X = -0.07, Y = 0, LX = -0.00666666666666667, LY = -0, RX = 0.03, RY = 0 },
							{ Linear = true, LockY = true, X = 0.02, Y = 0, LX = -0.03, LY = -0 }
						}
					},
				}
			},
		},
		Path1Displacement = BezierSpline {
			SplineColor = { Red = 255, Green = 0, Blue = 255 },
			NameSet = true,
			KeyFrames = {
				[0] = { 0, RH = { 0.666666666666667, 0 }, Flags = { LockedY = true } },
				[2] = { 0, LH = { 1.33333333333333, 0 }, RH = { 2.33333333333333, 0.1 }, Flags = { Linear = true, LockedY = true } },
				[3] = { 0.3, LH = { 2.66666666666667, 0.2 }, RH = { 4, 0.35 }, Flags = { Linear = true, LockedY = true } },
				[6] = { 0.45, LH = { 5, 0.4 }, RH = { 6.33333333333333, 0.483333333333333 }, Flags = { Linear = true, LockedY = true } },
				[7] = { 0.55, LH = { 6.66666666666667, 0.516666666666667 }, RH = { 7.33333333333333, 0.7 }, Flags = { Linear = true, LockedY = true } },
				[8] = { 1, LH = { 7.66666666666667, 0.85 }, Flags = { Linear = true, LockedY = true } }
			}
		},
		WhipNeg_Transform_OutSize = BezierSpline {
			SplineColor = { Red = 225, Green = 0, Blue = 157 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 1, RH = { 0.666666666666667, 1 }, Flags = { Linear = true } },
				[2] = { 1, LH = { 1.33333333333333, 1 }, RH = { 3, 1.02 }, Flags = { Linear = true } },
				[5] = { 1.06, LH = { 4, 1.04 }, RH = { 6, 1.04666666666667 }, Flags = { Linear = true } },
				[8] = { 1.02, LH = { 7, 1.03333333333333 }, Flags = { Linear = true } }
			}
		},
		WhipNeg_DirBlur_Out = DirectionalBlur {
			Inputs = {
				Length = Input {
					SourceOp = "WhipNeg_DirBlur_OutLength",
					Source = "Value",
				},
				Angle = Input { Value = 180, },
				Input = Input {
					SourceOp = "WhipNeg_Transform_Out",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 880, 49.5 } },
		},
		WhipNeg_DirBlur_OutLength = BezierSpline {
			SplineColor = { Red = 141, Green = 167, Blue = 243 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 0, RH = { 0.666666666666667, 0 }, Flags = { Linear = true } },
				[2] = { 0, LH = { 1.33333333333333, 0 }, RH = { 2.33333333333333, 0.116666666666667 }, Flags = { Linear = true } },
				[3] = { 0.35, LH = { 2.66666666666667, 0.233333333333333 }, RH = { 3.66666666666667, 0.406666666666667 }, Flags = { Linear = true } },
				[5] = { 0.52, LH = { 4.33333333333333, 0.463333333333333 }, RH = { 5.33333333333333, 0.506666666666667 }, Flags = { Linear = true } },
				[6] = { 0.48, LH = { 5.66666666666667, 0.493333333333333 }, RH = { 6.33333333333333, 0.336666666666667 }, Flags = { Linear = true } },
				[7] = { 0.05, LH = { 6.66666666666667, 0.193333333333333 }, RH = { 7.33333333333333, 0.04 }, Flags = { Linear = true } },
				[8] = { 0.02, LH = { 7.66666666666667, 0.03 }, Flags = { Linear = true } }
			}
		},
		WhipNeg_DirBlur_In = DirectionalBlur {
			Inputs = {
				Length = Input {
					SourceOp = "WhipNeg_DirBlur_InLength",
					Source = "Value",
				},
				Angle = Input { Value = 180, },
				Input = Input {
					SourceOp = "WhipNeg_Transform_In",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 660, 49.5 } },
		},
		WhipNeg_DirBlur_InLength = BezierSpline {
			SplineColor = { Red = 141, Green = 167, Blue = 243 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 0, RH = { 3, 0.14 }, Flags = { Linear = true } },
				[9] = { 0.42, LH = { 6, 0.28 }, RH = { 9.66666666666667, 0.363333333333333 }, Flags = { Linear = true } },
				[11] = { 0.25, LH = { 10.3333333333333, 0.306666666666667 }, RH = { 11.3333333333333, 0.166666666666667 }, Flags = { Linear = true } },
				[12] = { 0, LH = { 11.6666666666667, 0.0833333333333333 }, Flags = { Linear = true } }
			}
		},
		WhipNeg_Transform_In = Transform {
			Inputs = {
				Center = Input {
					SourceOp = "Path2",
					Source = "Position",
				},
				Size = Input {
					SourceOp = "WhipNeg_Transform_InSize",
					Source = "Value",
				},
				Edges = Input { Value = 3, },
				Input = Input {
					SourceOp = "MediaIn1",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 660, -16.5 } },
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
							{ Linear = true, LockY = true, X = 0, Y = 0, RX = -0.0133333333333333, RY = 0 },
							{ Linear = true, LockY = true, X = -0.04, Y = 0, LX = 0.0133333333333333, LY = -0, RX = 0.00999999999999999, RY = 0 },
							{ Linear = true, LockY = true, X = -0.01, Y = 0, LX = -0.00999999999999999, LY = -0, RX = 0.00333333333333334, RY = 0 },
							{ Linear = true, LockY = true, X = 0, Y = 0, LX = -0.00333333333333334, LY = -0 }
						}
					},
				}
			},
		},
		Path2Displacement = BezierSpline {
			SplineColor = { Red = 255, Green = 0, Blue = 255 },
			NameSet = true,
			KeyFrames = {
				[0] = { 0, RH = { 3, 0.166666666666667 }, Flags = { LockedY = true } },
				[9] = { 0.5, LH = { 6, 0.333333333333333 }, RH = { 9.66666666666667, 0.625 }, Flags = { Linear = true, LockedY = true } },
				[11] = { 0.875, LH = { 10.3333333333333, 0.75 }, RH = { 11.3333333333333, 0.916666666666667 }, Flags = { Linear = true, LockedY = true } },
				[12] = { 1, LH = { 11.6666666666667, 0.958333333333333 }, Flags = { Linear = true, LockedY = true } }
			}
		},
		WhipNeg_Transform_InSize = BezierSpline {
			SplineColor = { Red = 225, Green = 0, Blue = 157 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 1, RH = { 3, 1.02666666666667 }, Flags = { Linear = true } },
				[9] = { 1.08, LH = { 6, 1.05333333333333 }, RH = { 9.66666666666667, 1.06 }, Flags = { Linear = true } },
				[11] = { 1.02, LH = { 10.3333333333333, 1.04 }, RH = { 11.3333333333333, 1.01333333333333 }, Flags = { Linear = true } },
				[12] = { 1, LH = { 11.6666666666667, 1.00666666666667 }, Flags = { Linear = true } }
			}
		}
	}
}