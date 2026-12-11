{
	Tools = ordered() {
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
							MEDIA_AUDIO_START_TIME = 1,
							MEDIA_AUDIO_TRACK_ID = "Timeline Audio",
							MEDIA_AUDIO_TRACK_NAME = "Timeline Audio [test]"
						}
					},
					MEDIA_AUDIO_TRACKS_NUM = 1,
					MEDIA_HAS_AUDIO = true,
					MEDIA_HEIGHT = 1080,
					MEDIA_ID = "",
					MEDIA_IS_SOURCE_RES = false,
					MEDIA_MARK_IN = 1,
					MEDIA_MARK_OUT = 12,
					MEDIA_NAME = "Adjustment Clip",
					MEDIA_NUM_FRAMES = 12,
					MEDIA_PAR = 1,
					MEDIA_SRC_FRAME_RATE = 24,
					MEDIA_START_FRAME = 1,
					MEDIA_WIDTH = 1920,
				},
			},
			Inputs = {
				GlobalIn = Input { Value = 1, },
				GlobalOut = Input { Value = 12, },
				AudioTrack = Input { Value = FuID { "Timeline Audio" }, },
				Layer = Input { Value = "0", },
				ClipTimeStart = Input { Value = 1, },
				ClipTimeEnd = Input { Value = 12, },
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
		},
		YDisp_Transform_Out = Transform {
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
			ViewInfo = OperatorInfo { Pos = { 275, 49.5 } },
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
							{ Linear = true, LockY = true, X = 0, Y = 0, RX = 0, RY = 0.0466666666666667 },
							{ Linear = true, LockY = true, X = 0, Y = 0.14, LX = 0, LY = -0.0466666666666667, RX = 0, RY = -0.1 },
							{ Linear = true, LockY = true, X = 0, Y = -0.16, LX = -0, LY = 0.1, RX = 0, RY = -0.08 },
							{ Linear = true, LockY = true, X = 0, Y = -0.4, LX = -0, LY = 0.08 }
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
				[0] = { 0, RH = { 0.666666666666667, 0.0686274509803921 }, Flags = { Linear = true, LockedY = true } },
				[2] = { 0.205882352941176, LH = { 1.33333333333333, 0.137254901960784 }, RH = { 2.66666666666667, 0.352941176470588 }, Flags = { Linear = true, LockedY = true } },
				[4] = { 0.647058823529412, LH = { 3.33333333333333, 0.5 }, RH = { 4.66666666666667, 0.764705882352941 }, Flags = { Linear = true, LockedY = true } },
				[6] = { 1, LH = { 5.33333333333333, 0.882352941176471 }, Flags = { Linear = true, LockedY = true } }
			}
		},
		YDisp_DirBlur_Out = DirectionalBlur {
			Inputs = {
				Type = Input { Value = 1, },
				Length = Input {
					SourceOp = "YDisp_DirBlur_OutLength",
					Source = "Value",
				},
				Angle = Input { Value = 90, },
				Input = Input {
					SourceOp = "YDisp_Transform_Out",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 385, 49.5 } },
		},
		YDisp_DirBlur_OutLength = BezierSpline {
			SplineColor = { Red = 141, Green = 167, Blue = 243 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 0, RH = { 0.666666666666667, 0.0733333333333333 }, Flags = { Linear = true } },
				[2] = { 0.22, LH = { 1.33333333333333, 0.146666666666667 }, RH = { 2.66666666666667, 0.273333333333333 }, Flags = { Linear = true } },
				[4] = { 0.38, LH = { 3.33333333333333, 0.326666666666667 }, RH = { 4.66666666666667, 0.426666666666667 }, Flags = { Linear = true } },
				[6] = { 0.52, LH = { 5.33333333333333, 0.473333333333333 }, Flags = { Linear = true } }
			}
		},
		YDisp_Transform_In = Transform {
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
			ViewInfo = OperatorInfo { Pos = { 275, 82.5 } },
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
							{ Linear = true, LockY = true, X = 0, Y = 0, RX = 0, RY = 0.133333333333333 },
							{ Linear = true, LockY = true, X = 0, Y = 0.4, LX = -0, LY = -0.133333333333333, RX = 0, RY = -0.156666666666667 },
							{ Linear = true, LockY = true, X = 0, Y = -0.07, LX = -0, LY = 0.156666666666667, RX = 0, RY = 0.0333333333333333 },
							{ Linear = true, LockY = true, X = 0, Y = 0.03, LX = -0, LY = -0.0333333333333333, RX = 0, RY = -0.01 },
							{ Linear = true, LockY = true, X = 0, Y = 0, LX = -0, LY = 0.01 }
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
				[2] = { 0, RH = { 3.33333333333333, 0.133333333333333 }, Flags = { LockedY = true } },
				[6] = { 0.4, LH = { 4.66666666666667, 0.266666666666667 }, RH = { 6.66666666666667, 0.556666666666667 }, Flags = { Linear = true, LockedY = true } },
				[8] = { 0.87, LH = { 7.33333333333333, 0.713333333333333 }, RH = { 8.66666666666667, 0.903333333333333 }, Flags = { Linear = true, LockedY = true } },
				[10] = { 0.97, LH = { 9.33333333333333, 0.936666666666667 }, RH = { 10.6666666666667, 0.98 }, Flags = { Linear = true, LockedY = true } },
				[12] = { 1, LH = { 11.3333333333333, 0.99 }, Flags = { Linear = true, LockedY = true } }
			}
		},
		YDisp_DirBlur_In = DirectionalBlur {
			Inputs = {
				Type = Input { Value = 1, },
				Length = Input {
					SourceOp = "YDisp_DirBlur_InLength",
					Source = "Value",
				},
				Angle = Input { Value = 90, },
				Input = Input {
					SourceOp = "YDisp_Transform_In",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 385, 82.5 } },
		},
		YDisp_DirBlur_InLength = BezierSpline {
			SplineColor = { Red = 141, Green = 167, Blue = 243 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[2] = { 0, RH = { 3.33333333333333, 0.173333333333333 }, Flags = { Linear = true } },
				[6] = { 0.52, LH = { 4.66666666666667, 0.346666666666667 }, RH = { 6.66666666666667, 0.426666666666667 }, Flags = { Linear = true } },
				[8] = { 0.24, LH = { 7.33333333333333, 0.333333333333333 }, RH = { 8.66666666666667, 0.186666666666667 }, Flags = { Linear = true } },
				[10] = { 0.08, LH = { 9.33333333333333, 0.133333333333333 }, RH = { 10.6666666666667, 0.0533333333333333 }, Flags = { Linear = true } },
				[12] = { 0, LH = { 11.3333333333333, 0.0266666666666667 }, Flags = { Linear = true } }
			}
		},
		YDisp_Cut = Dissolve {
			Transitions = {
				[0] = "DFTDissolve"
			},
			Inputs = {
				ProcessLayers = Input { Value = FuID { ":All" }, },
				Mix = Input {
					SourceOp = "YDisp_CutBackgroundForeground",
					Source = "Value",
				},
				Background = Input {
					SourceOp = "YDisp_DirBlur_Out",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "YDisp_DirBlur_In",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 495, 49.5 } },
		},
		YDisp_CutBackgroundForeground = BezierSpline {
			SplineColor = { Red = 131, Green = 88, Blue = 251 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[2] = { 1, RH = { 3, 0.666666666666667 }, Flags = { Linear = true } },
				[5] = { 0, LH = { 4, 0.333333333333333 }, RH = { 5.66666666666667, 0.333333333333333 }, Flags = { Linear = true } },
				[7] = { 1, LH = { 6.33333333333333, 0.666666666666667 }, Flags = { Linear = true } }
			}
		},
		YDisp_ExposureFlash = ColorCorrector {
			Inputs = {
				MasterRGBGain = Input {
					SourceOp = "YDisp_ExposureFlashMasterRGBGain",
					Source = "Value",
				},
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
					SourceOp = "YDisp_Cut",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 605, 49.5 } },
		},
		YDisp_ExposureFlashMasterRGBGain = BezierSpline {
			SplineColor = { Red = 153, Green = 243, Blue = 219 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 1, RH = { 0.666666666666667, 1 }, Flags = { Linear = true } },
				[2] = { 1, LH = { 1.33333333333333, 1 }, RH = { 2.66666666666667, 1.11666666666667 }, Flags = { Linear = true } },
				[4] = { 1.35, LH = { 3.33333333333333, 1.23333333333333 }, RH = { 4.66666666666667, 1.61666666666667 }, Flags = { Linear = true } },
				[6] = { 2.15, LH = { 5.33333333333333, 1.88333333333333 }, RH = { 6.66666666666667, 1.88333333333333 }, Flags = { Linear = true } },
				[8] = { 1.35, LH = { 7.33333333333333, 1.61666666666667 }, RH = { 9.33333333333333, 1.23333333333333 }, Flags = { Linear = true } },
				[12] = { 1, LH = { 10.6666666666667, 1.11666666666667 }, Flags = { Linear = true } }
			}
		},
		YDisp_Invert = ColorGain {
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
					SourceOp = "YDisp_ExposureFlash",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 715, 82.5 } },
		},
		YDisp_InvertSwitch = Dissolve {
			Transitions = {
				[0] = "DFTDissolve"
			},
			Inputs = {
				ProcessLayers = Input { Value = FuID { ":All" }, },
				Mix = Input {
					SourceOp = "YDisp_InvertSwitchBackgroundForeground",
					Source = "Value",
				},
				Background = Input {
					SourceOp = "YDisp_ExposureFlash",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "YDisp_Invert",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 715, 49.5 } },
		},
		YDisp_InvertSwitchBackgroundForeground = BezierSpline {
			SplineColor = { Red = 131, Green = 88, Blue = 251 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[2] = { 1, RH = { 2.66666666666667, 0.666666666666667 }, Flags = { Linear = true } },
				[4] = { 0, LH = { 3.33333333333333, 0.333333333333333 }, RH = { 4.66666666666667, 0.283333333333333 }, Flags = { Linear = true } },
				[6] = { 0.85, LH = { 5.33333333333333, 0.566666666666667 }, RH = { 6.66666666666667, 0.566666666666667 }, Flags = { Linear = true } },
				[8] = { 0, LH = { 7.33333333333333, 0.283333333333333 }, Flags = { Linear = true } }
			}
		},
		YDisp_Chroma_B = Transform {
			Inputs = {
				Center = Input {
					SourceOp = "Path4",
					Source = "Position",
				},
				Edges = Input { Value = 3, },
				Input = Input {
					SourceOp = "YDisp_InvertSwitch",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 935, 82.5 } },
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
							{ Linear = true, LockY = true, X = 0, Y = 0, LX = -0, LY = -0, RX = 0, RY = -0.00600000000000001 },
							{ Linear = true, LockY = true, X = 0, Y = -0.018, LX = -0, LY = 0.00600000000000001, RX = 0, RY = 0.00600000000000001 },
							{ Linear = true, LockY = true, X = 0, Y = 0, LX = -0, LY = -0.00600000000000001 }
						}
					},
				}
			},
		},
		Path4Displacement = BezierSpline {
			SplineColor = { Red = 255, Green = 0, Blue = 255 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 0, RH = { 0.666666666666667, 0 }, Flags = { Linear = true, LockedY = true } },
				[2] = { 0, LH = { 1.33333333333333, 0 }, RH = { 3.33333333333333, 0.166666666666667 }, Flags = { Linear = true, LockedY = true } },
				[6] = { 0.5, LH = { 4.66666666666667, 0.333333333333333 }, RH = { 8, 0.666666666666667 }, Flags = { Linear = true, LockedY = true } },
				[12] = { 1, LH = { 10, 0.833333333333333 }, Flags = { Linear = true, LockedY = true } }
			}
		},
		YDisp_Chroma_R = Transform {
			Inputs = {
				Center = Input {
					SourceOp = "Path3",
					Source = "Position",
				},
				Edges = Input { Value = 3, },
				Input = Input {
					SourceOp = "YDisp_InvertSwitch",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 935, 16.5 } },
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
							{ Linear = true, LockY = true, X = 0, Y = 0, LX = -0, LY = -0, RX = 0, RY = 0.00600000000000001 },
							{ Linear = true, LockY = true, X = 0, Y = 0.018, LX = -0, LY = -0.00600000000000001, RX = 0, RY = -0.00600000000000001 },
							{ Linear = true, LockY = true, X = 0, Y = 0, LX = -0, LY = 0.00600000000000001 }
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
				[0] = { 0, RH = { 0.666666666666667, 0 }, Flags = { Linear = true, LockedY = true } },
				[2] = { 0, LH = { 1.33333333333333, 0 }, RH = { 3.33333333333333, 0.166666666666667 }, Flags = { Linear = true, LockedY = true } },
				[6] = { 0.5, LH = { 4.66666666666667, 0.333333333333333 }, RH = { 8, 0.666666666666667 }, Flags = { Linear = true, LockedY = true } },
				[12] = { 1, LH = { 10, 0.833333333333333 }, Flags = { Linear = true, LockedY = true } }
			}
		},
		YDisp_CombineR = ChannelBoolean {
			Inputs = {
				Background = Input {
					SourceOp = "YDisp_InvertSwitch",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "YDisp_Chroma_R",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 1045, 49.5 } },
		},
		YDisp_Final_Out = ChannelBoolean {
			Inputs = {
				ToRed = Input { Value = 4, },
				ToGreen = Input { Value = 4, },
				ToAlpha = Input { Value = 4, },
				Background = Input {
					SourceOp = "YDisp_CombineR",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "YDisp_Chroma_B",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 1155, 49.5 } },
		},
		MediaOut1 = MediaOut {
			CtrlWZoom = false,
			Inputs = {
				Index = Input { Value = "0", },
				Input = Input {
					SourceOp = "YDisp_Final_Out",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 1320, 82.5 } },
		}
	}
}