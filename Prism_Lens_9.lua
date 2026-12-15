{
	Tools = ordered() {
		RubberWhip_Invert = ColorGain {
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
					SourceOp = "RubberWhip_Warp",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 660, 346.5 } },
		},
		RubberWhip_SolarizeGrade = ColorCorrector {
			Inputs = {
				WheelTintAngle1 = Input { Value = 0.56, },
				WheelTintLength1 = Input { Value = 0.2, },
				MasterRGBContrast = Input { Value = 1.38, },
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
					SourceOp = "RubberWhip_Invert",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 660, 445.5 } },
		},
		MediaOut1 = MediaOut {
			Inputs = {
				Index = Input { Value = "0", },
				Input = Input {
					SourceOp = "RubberWhip_Final_Out",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 440, 544.5 } },
		},
		RubberWhip_Final_Out = Dissolve {
			Transitions = {
				[0] = "DFTDissolve"
			},
			Inputs = {
				ProcessLayers = Input { Value = FuID { ":All" }, },
				Mix = Input {
					SourceOp = "RubberWhip_Final_OutBackgroundForeground",
					Source = "Value",
				},
				Background = Input {
					SourceOp = "RubberWhip_Warp",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "RubberWhip_SolarizeGrade",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 440, 445.5 } },
		},
		RubberWhip_Final_OutBackgroundForeground = BezierSpline {
			SplineColor = { Red = 131, Green = 88, Blue = 251 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 1, RH = { 0.666666666666667, 0.666666666666667 }, Flags = { Linear = true } },
				[2] = { 0, LH = { 1.33333333333333, 0.333333333333333 }, RH = { 2.33333333333333, 0.333333333333333 }, Flags = { Linear = true } },
				[3] = { 1, LH = { 2.66666666666667, 0.666666666666667 }, RH = { 3.33333333333333, 1 }, Flags = { Linear = true } },
				[4] = { 1, LH = { 3.66666666666667, 1 }, RH = { 4.33333333333333, 0.666666666666667 }, Flags = { Linear = true } },
				[5] = { 0, LH = { 4.66666666666667, 0.333333333333333 }, RH = { 5.33333333333333, 0 }, Flags = { Linear = true } },
				[6] = { 0, LH = { 5.66666666666667, 0 }, RH = { 6.33333333333333, 0.333333333333333 }, Flags = { Linear = true } },
				[7] = { 1, LH = { 6.66666666666667, 0.666666666666667 }, RH = { 7.33333333333333, 0.666666666666667 }, Flags = { Linear = true } },
				[8] = { 0, LH = { 7.66666666666667, 0.333333333333333 }, RH = { 8.33333333333333, 0.333333333333333 }, Flags = { Linear = true } },
				[9] = { 1, LH = { 8.66666666666667, 0.666666666666667 }, RH = { 9.33333333333333, 0.666666666666667 }, Flags = { Linear = true } },
				[10] = { 0, LH = { 9.66666666666667, 0.333333333333333 }, Flags = { Linear = true } }
			}
		},
		RubberWhip_Warp = Displace {
			Inputs = {
				XOffset = Input { Value = -0.5, },
				XRefraction = Input {
					SourceOp = "RubberWhip_WarpXRefraction",
					Source = "Value",
				},
				YOffset = Input { Value = -0.5, },
				YRefraction = Input {
					SourceOp = "RubberWhip_WarpYRefraction",
					Source = "Value",
				},
				Input = Input {
					SourceOp = "RubberWhip_Cut",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "RubberWhip_WaveMap",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 440, 313.5 } },
		},
		RubberWhip_WarpXRefraction = BezierSpline {
			SplineColor = { Red = 251, Green = 59, Blue = 28 },
			NameSet = true,
			KeyFrames = {
				[0] = { 0.02, RH = { 1, 0.0433333333333333 }, Flags = { Linear = true } },
				[3] = { 0.09, LH = { 2, 0.0666666666666667 }, RH = { 3.66666666666667, 0.0333333333333333 }, Flags = { Linear = true } },
				[5] = { -0.08, LH = { 4.33333333333333, -0.0233333333333333 }, RH = { 5.66666666666667, -0.03 }, Flags = { Linear = true } },
				[7] = { 0.07, LH = { 6.33333333333333, 0.02 }, RH = { 7.66666666666667, 0.0233333333333333 }, Flags = { Linear = true } },
				[9] = { -0.07, LH = { 8.33333333333333, -0.0233333333333333 }, RH = { 9.66666666666667, -0.0466666666666667 }, Flags = { Linear = true } },
				[11] = { 0, LH = { 10.3333333333333, -0.0233333333333333 }, Flags = { Linear = true } }
			}
		},
		RubberWhip_WarpYRefraction = BezierSpline {
			SplineColor = { Red = 252, Green = 131, Blue = 27 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 0, RH = { 1, 0.00733333333333333 }, Flags = { Linear = true } },
				[3] = { 0.022, LH = { 2, 0.0146666666666667 }, RH = { 3.66666666666667, 0.00733333333333333 }, Flags = { Linear = true } },
				[5] = { -0.022, LH = { 4.33333333333333, -0.00733333333333333 }, RH = { 6.33333333333333, -0.00866666666666667 }, Flags = { Linear = true } },
				[9] = { 0.018, LH = { 7.66666666666667, 0.00466666666666666 }, RH = { 9.66666666666667, 0.012 }, Flags = { Linear = true } },
				[11] = { 0, LH = { 10.3333333333333, 0.006 }, Flags = { Linear = true } }
			}
		},
		RubberWhip_WaveMap = FastNoise {
			Inputs = {
				GlobalOut = Input { Value = 16, },
				Width = Input { Value = 1920, },
				Height = Input { Value = 1080, },
				UseFrameFormatSettings = Input { Value = 1, },
				["Gamut.SLogVersion"] = Input { Value = FuID { "SLog2" }, },
				Detail = Input { Value = 1.5, },
				Contrast = Input { Value = 3.2, },
				XScale = Input { Value = 0.55, },
				YScale = Input { Value = 16, },
				SeetheRate = Input { Value = 1.6, }
			},
			ViewInfo = OperatorInfo { Pos = { 275, 313.5 } },
		},
		RubberWhip_BlurOut = DirectionalBlur {
			Inputs = {
				Length = Input {
					SourceOp = "RubberWhip_BlurOutLength",
					Source = "Value",
				},
				Angle = Input {
					SourceOp = "RubberWhip_BlurOutAngle",
					Source = "Value",
				},
				Input = Input {
					SourceOp = "RubberWhip_TrOut",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 550, 181.5 } },
		},
		RubberWhip_BlurOutLength = BezierSpline {
			SplineColor = { Red = 141, Green = 167, Blue = 243 },
			NameSet = true,
			KeyFrames = {
				[0] = { 0.28, RH = { 0.666666666666667, 0.373333333333333 }, Flags = { Linear = true } },
				[2] = { 0.56, LH = { 1.33333333333333, 0.466666666666667 }, RH = { 2.33333333333333, 0.593333333333333 }, Flags = { Linear = true } },
				[3] = { 0.66, LH = { 2.66666666666667, 0.626666666666667 }, RH = { 3.33333333333333, 0.646666666666667 }, Flags = { Linear = true } },
				[4] = { 0.62, LH = { 3.66666666666667, 0.633333333333333 }, RH = { 4.33333333333333, 0.593333333333333 }, Flags = { Linear = true } },
				[5] = { 0.54, LH = { 4.66666666666667, 0.566666666666667 }, RH = { 5.33333333333333, 0.48 }, Flags = { Linear = true } },
				[6] = { 0.36, LH = { 5.66666666666667, 0.42 }, RH = { 6.33333333333333, 0.386666666666667 }, Flags = { Linear = true } },
				[7] = { 0.44, LH = { 6.66666666666667, 0.413333333333333 }, RH = { 7.33333333333333, 0.466666666666667 }, Flags = { Linear = true } },
				[8] = { 0.52, LH = { 7.66666666666667, 0.493333333333333 }, Flags = { Linear = true } }
			}
		},
		RubberWhip_BlurOutAngle = BezierSpline {
			SplineColor = { Red = 14, Green = 221, Blue = 144 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 0, RH = { 1.33333333333333, 0 }, Flags = { Linear = true } },
				[4] = { 0, LH = { 2.66666666666667, 0 }, RH = { 4.33333333333333, 60 }, Flags = { Linear = true } },
				[5] = { 180, LH = { 4.66666666666667, 120 }, RH = { 5.33333333333333, 180 }, Flags = { Linear = true } },
				[6] = { 180, LH = { 5.66666666666667, 180 }, RH = { 6.33333333333333, 120 }, Flags = { Linear = true } },
				[7] = { 0, LH = { 6.66666666666667, 60 }, RH = { 7.33333333333333, 0 }, Flags = { Linear = true } },
				[8] = { 0, LH = { 7.66666666666667, 0 }, Flags = { Linear = true } }
			}
		},
		RubberWhip_Cut = Dissolve {
			Transitions = {
				[0] = "DFTDissolve"
			},
			Inputs = {
				ProcessLayers = Input { Value = FuID { ":All" }, },
				Mix = Input {
					SourceOp = "RubberWhip_CutBackgroundForeground",
					Source = "Value",
				},
				Background = Input {
					SourceOp = "RubberWhip_BlurOut",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "RubberWhip_BlurIn",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 440, 247.5 } },
		},
		RubberWhip_CutBackgroundForeground = BezierSpline {
			SplineColor = { Red = 131, Green = 88, Blue = 251 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 1, RH = { 2.66666666666667, 0.666666666666667 }, Flags = { Linear = true } },
				[8] = { 0, LH = { 5.33333333333333, 0.333333333333333 }, RH = { 8.33333333333333, 0.333333333333333 }, Flags = { Linear = true } },
				[9] = { 1, LH = { 8.66666666666667, 0.666666666666667 }, Flags = { Linear = true } }
			}
		},
		RubberWhip_TrOut = Transform {
			Inputs = {
				Center = Input {
					SourceOp = "Path1",
					Source = "Position",
				},
				Edges = Input { Value = 3, },
				Input = Input {
					SourceOp = "MediaIn1",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 550, 115.5 } },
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
							{ Linear = true, LockY = true, X = 0, Y = 0, RX = -0.0166666666666667, RY = 0 },
							{ Linear = true, LockY = true, X = -0.05, Y = 0, LX = 0.0166666666666667, LY = -0, RX = -0.01, RY = 0 },
							{ Linear = true, LockY = true, X = -0.08, Y = 0, LX = 0.01, LY = -0, RX = 0.05, RY = 0 },
							{ Linear = true, LockY = true, X = 0.07, Y = 0, LX = -0.05, LY = -0, RX = -0.00999999999999997, RY = 0 },
							{ Linear = true, LockY = true, X = 0.04, Y = 0, LX = 0.00999999999999997, LY = -0, RX = -0.0333333333333333, RY = 0 },
							{ Linear = true, LockY = true, X = -0.06, Y = 0, LX = 0.0333333333333333, LY = -0, RX = -0.00666666666666667, RY = 0 },
							{ Linear = true, LockY = true, X = -0.08, Y = 0, LX = 0.00666666666666667, LY = -0 }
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
				[0] = { 0, RH = { 0.666666666666667, 0.043859649122807 }, Flags = { LockedY = true } },
				[2] = { 0.131578947368421, LH = { 1.33333333333333, 0.087719298245614 }, RH = { 2.66666666666667, 0.157894736842105 }, Flags = { Linear = true, LockedY = true } },
				[4] = { 0.210526315789474, LH = { 3.33333333333333, 0.18421052631579 }, RH = { 4.33333333333333, 0.342105263157895 }, Flags = { Linear = true, LockedY = true } },
				[5] = { 0.605263157894737, LH = { 4.66666666666667, 0.473684210526316 }, RH = { 5.33333333333333, 0.631578947368421 }, Flags = { Linear = true, LockedY = true } },
				[6] = { 0.684210526315789, LH = { 5.66666666666667, 0.657894736842105 }, RH = { 6.33333333333333, 0.771929824561403 }, Flags = { Linear = true, LockedY = true } },
				[7] = { 0.947368421052632, LH = { 6.66666666666667, 0.859649122807018 }, RH = { 7.33333333333333, 0.964912280701754 }, Flags = { Linear = true, LockedY = true } },
				[8] = { 1, LH = { 7.66666666666667, 0.982456140350877 }, Flags = { Linear = true, LockedY = true } }
			}
		},
		RubberWhip_BlurIn = DirectionalBlur {
			Inputs = {
				Length = Input {
					SourceOp = "RubberWhip_BlurInLength",
					Source = "Value",
				},
				Angle = Input {
					SourceOp = "RubberWhip_BlurInAngle",
					Source = "Value",
				},
				Input = Input {
					SourceOp = "RubberWhip_TrIn",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 330, 181.5 } },
		},
		RubberWhip_BlurInLength = BezierSpline {
			SplineColor = { Red = 141, Green = 167, Blue = 243 },
			NameSet = true,
			KeyFrames = {
				[0] = { 0, RH = { 3, 0.173333333333333 }, Flags = { Linear = true } },
				[9] = { 0.52, LH = { 6, 0.346666666666667 }, RH = { 9.33333333333333, 0.393333333333333 }, Flags = { Linear = true } },
				[10] = { 0.14, LH = { 9.66666666666667, 0.266666666666667 }, RH = { 10.3333333333333, 0.0933333333333334 }, Flags = { Linear = true } },
				[11] = { 0, LH = { 10.6666666666667, 0.0466666666666667 }, Flags = { Linear = true } }
			}
		},
		RubberWhip_BlurInAngle = BezierSpline {
			SplineColor = { Red = 14, Green = 221, Blue = 144 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 0, RH = { 3, 60 }, Flags = { Linear = true } },
				[9] = { 180, LH = { 6, 120 }, RH = { 9.33333333333333, 120 }, Flags = { Linear = true } },
				[10] = { 0, LH = { 9.66666666666667, 60 }, Flags = { Linear = true } }
			}
		},
		MediaIn1 = MediaIn {
			ExtentSet = true,
			CustomData = { MediaProps = { MEDIA_HAS_AUDIO = true, MEDIA_HEIGHT = 1080, MEDIA_AUDIO_TRACKS_NUM = 1, MEDIA_AUDIO_TRACKS_DESC = { { MEDIA_AUDIO_BIT_DEPTH = 32, MEDIA_AUDIO_TRACK_ID = "Timeline Audio", MEDIA_AUDIO_TRACK_NAME = "Timeline Audio [test]", MEDIA_AUDIO_NUM_CHANNELS = 2, MEDIA_AUDIO_START_TIME = 0, MEDIA_AUDIO_SAMPLE_RATE = 48000, MEDIA_AUDIO_FRAME_RATE = 24 } }, MEDIA_PAR = 1, MEDIA_START_FRAME = 0, MEDIA_ID = "", MEDIA_IS_SOURCE_RES = false, MEDIA_SRC_FRAME_RATE = 24, MEDIA_MARK_OUT = 16, MEDIA_WIDTH = 1920, MEDIA_NUM_FRAMES = 17, MEDIA_MARK_IN = 0, MEDIA_NAME = "Adjustment Clip" }, },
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
			ViewInfo = OperatorInfo { Pos = { 440, 16.5 } },
			Version = 1
		},
		Left = AudioDisplay {
		},
		Right = AudioDisplay {
			CtrlWZoom = false,
		},
		RubberWhip_TrIn = Transform {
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
			ViewInfo = OperatorInfo { Pos = { 330, 115.5 } },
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
							{ Linear = true, LockY = true, X = 0, Y = 0, RX = 0.0133333333333333, RY = 0 },
							{ Linear = true, LockY = true, X = 0.04, Y = 0, LX = -0.0133333333333333, LY = -0, RX = -0.015, RY = 0 },
							{ Linear = true, LockY = true, X = -0.005, Y = 0, LX = 0.015, LY = -0, RX = 0.00166666666666667, RY = 0 },
							{ Linear = true, LockY = true, X = 0, Y = 0, LX = -0.00166666666666667, LY = -0 }
						}
					},
				}
			},
		},
		Path2Displacement = BezierSpline {
			SplineColor = { Red = 255, Green = 0, Blue = 255 },
			NameSet = true,
			KeyFrames = {
				[0] = { 0, RH = { 3, 0.148148148148148 }, Flags = { LockedY = true } },
				[9] = { 0.444444444444444, LH = { 6, 0.296296296296296 }, RH = { 9.33333333333333, 0.611111111111111 }, Flags = { Linear = true, LockedY = true } },
				[10] = { 0.944444444444444, LH = { 9.66666666666667, 0.777777777777778 }, RH = { 10.3333333333333, 0.962962962962963 }, Flags = { Linear = true, LockedY = true } },
				[11] = { 1, LH = { 10.6666666666667, 0.981481481481482 }, Flags = { Linear = true, LockedY = true } }
			}
		}
	}
}