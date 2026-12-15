{
	Tools = ordered() {
		MediaOut1 = MediaOut {
			CtrlWZoom = false,
			Inputs = {
				Index = Input { Value = "0", },
				Input = Input {
					SourceOp = "Vortex_AmberIndigoGrade",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 440, 511.5 } },
		},
		Vortex_AmberIndigoGrade = ColorCorrector {
			Inputs = {
				WheelTintAngle2 = Input { Value = 0.72, },
				WheelTintLength2 = Input { Value = 0.35, },
				MasterRGBContrast = Input { Value = 1.42, },
				MasterRGBGain = Input { Value = 1.25, },
				ShadowsRGBGain = Input { Value = 0.9, },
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
					SourceOp = "Vortex_Invert",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 440, 445.5 } },
		},
		Vortex_SwirlMap = FastNoise {
			Inputs = {
				GlobalOut = Input { Value = 16, },
				Width = Input { Value = 1920, },
				Height = Input { Value = 1080, },
				UseFrameFormatSettings = Input { Value = 1, },
				["Gamut.SLogVersion"] = Input { Value = FuID { "SLog2" }, },
				Contrast = Input { Value = 3.4, },
				XScale = Input { Value = 3.5, },
				YScale = Input { Value = 3.5, },
				SeetheRate = Input { Value = 1.6, }
			},
			ViewInfo = OperatorInfo { Pos = { 275, 313.5 } },
		},
		Vortex_Warp = Displace {
			Inputs = {
				Type = Input { Value = 1, },
				Offset = Input { Value = -0.5, },
				RefractionStrength = Input {
					SourceOp = "Vortex_WarpRefractionStrength",
					Source = "Value",
				},
				Input = Input {
					SourceOp = "Vortex_Cut",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "Vortex_SwirlMap",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 440, 313.5 } },
		},
		Vortex_WarpRefractionStrength = BezierSpline {
			SplineColor = { Red = 217, Green = 215, Blue = 243 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 0, RH = { 1.33333333333333, 0.03 }, Flags = { Linear = true } },
				[4] = { 0.09, LH = { 2.66666666666667, 0.06 }, RH = { 4.33333333333333, 0.1 }, Flags = { Linear = true } },
				[5] = { 0.12, LH = { 4.66666666666667, 0.11 }, RH = { 5.33333333333333, 0.0633333333333333 }, Flags = { Linear = true } },
				[6] = { -0.05, LH = { 5.66666666666667, 0.00666666666666667 }, RH = { 6.66666666666667, -0.06 }, Flags = { Linear = true } },
				[8] = { -0.08, LH = { 7.33333333333333, -0.07 }, RH = { 8.66666666666667, -0.0533333333333333 }, Flags = { Linear = true } },
				[10] = { 0, LH = { 9.33333333333333, -0.0266666666666667 }, Flags = { Linear = true } }
			}
		},
		Vortex_SpinBlur_Out = DirectionalBlur {
			Inputs = {
				Type = Input { Value = 3, },
				Length = Input {
					SourceOp = "Vortex_SpinBlur_OutLength",
					Source = "Value",
				},
				Input = Input {
					SourceOp = "Vortex_TrOut",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 605, 181.5 } },
		},
		Vortex_SpinBlur_OutLength = BezierSpline {
			SplineColor = { Red = 141, Green = 167, Blue = 243 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 0, RH = { 0.666666666666667, 0.08 }, Flags = { Linear = true } },
				[2] = { 0.24, LH = { 1.33333333333333, 0.16 }, RH = { 2.66666666666667, 0.333333333333333 }, Flags = { Linear = true } },
				[4] = { 0.52, LH = { 3.33333333333333, 0.426666666666667 }, RH = { 4.33333333333333, 0.553333333333333 }, Flags = { Linear = true } },
				[5] = { 0.62, LH = { 4.66666666666667, 0.586666666666667 }, RH = { 5.33333333333333, 0.506666666666667 }, Flags = { Linear = true } },
				[6] = { 0.28, LH = { 5.66666666666667, 0.393333333333333 }, RH = { 6.33333333333333, 0.333333333333333 }, Flags = { Linear = true } },
				[7] = { 0.44, LH = { 6.66666666666667, 0.386666666666667 }, Flags = { Linear = true } }
			}
		},
		Vortex_SpinBlur_In = DirectionalBlur {
			Inputs = {
				Type = Input { Value = 3, },
				Length = Input {
					SourceOp = "Vortex_SpinBlur_InLength",
					Source = "Value",
				},
				Input = Input {
					SourceOp = "Vortex_TrIn",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 275, 181.5 } },
		},
		Vortex_SpinBlur_InLength = BezierSpline {
			SplineColor = { Red = 141, Green = 167, Blue = 243 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 0, RH = { 2.66666666666667, 0.16 }, Flags = { Linear = true } },
				[8] = { 0.48, LH = { 5.33333333333333, 0.32 }, RH = { 8.33333333333333, 0.38 }, Flags = { Linear = true } },
				[9] = { 0.18, LH = { 8.66666666666667, 0.28 }, RH = { 9.33333333333333, 0.136666666666667 }, Flags = { Linear = true } },
				[10] = { 0.05, LH = { 9.66666666666667, 0.0933333333333333 }, RH = { 10.3333333333333, 0.0333333333333333 }, Flags = { Linear = true } },
				[11] = { 0, LH = { 10.6666666666667, 0.0166666666666667 }, Flags = { Linear = true } }
			}
		},
		Vortex_TrIn = Transform {
			Inputs = {
				Size = Input {
					SourceOp = "Vortex_TrInSize",
					Source = "Value",
				},
				Angle = Input {
					SourceOp = "Vortex_TrInAngle",
					Source = "Value",
				},
				Edges = Input { Value = 3, },
				Input = Input {
					SourceOp = "MediaIn1",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 275, 115.5 } },
		},
		Vortex_TrInSize = BezierSpline {
			SplineColor = { Red = 225, Green = 0, Blue = 225 },
			NameSet = true,
			KeyFrames = {
				[0] = { 1, RH = { 2.66666666666667, 1.08666666666667 }, Flags = { Linear = true } },
				[8] = { 1.26, LH = { 5.33333333333333, 1.17333333333333 }, RH = { 8.33333333333333, 1.19333333333333 }, Flags = { Linear = true } },
				[9] = { 1.06, LH = { 8.66666666666667, 1.12666666666667 }, RH = { 9.66666666666667, 1.04 }, Flags = { Linear = true } },
				[11] = { 1, LH = { 10.3333333333333, 1.02 }, Flags = { Linear = true } }
			}
		},
		Vortex_TrInAngle = BezierSpline {
			SplineColor = { Red = 14, Green = 221, Blue = 144 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 0, RH = { 2.66666666666667, 8 }, Flags = { Linear = true } },
				[8] = { 24, LH = { 5.33333333333333, 16 }, RH = { 8.33333333333333, 14.6666666666667 }, Flags = { Linear = true } },
				[9] = { -4, LH = { 8.66666666666667, 5.33333333333333 }, RH = { 9.33333333333333, -2.16666666666667 }, Flags = { Linear = true } },
				[10] = { 1.5, LH = { 9.66666666666667, -0.333333333333333 }, RH = { 10.3333333333333, 1 }, Flags = { Linear = true } },
				[11] = { 0, LH = { 10.6666666666667, 0.5 }, Flags = { Linear = true } }
			}
		},
		MediaIn1 = MediaIn {
			ExtentSet = true,
			CustomData = { MediaProps = { MEDIA_NAME = "Adjustment Clip", MEDIA_START_FRAME = 0, MEDIA_IS_SOURCE_RES = false, MEDIA_WIDTH = 1920, MEDIA_PAR = 1, MEDIA_HEIGHT = 1080, MEDIA_SRC_FRAME_RATE = 24, MEDIA_AUDIO_TRACKS_NUM = 1, MEDIA_ID = "", MEDIA_MARK_OUT = 16, MEDIA_HAS_AUDIO = true, MEDIA_NUM_FRAMES = 17, MEDIA_MARK_IN = 0, MEDIA_AUDIO_TRACKS_DESC = { { MEDIA_AUDIO_BIT_DEPTH = 32, MEDIA_AUDIO_TRACK_ID = "Timeline Audio", MEDIA_AUDIO_TRACK_NAME = "Timeline Audio [test]", MEDIA_AUDIO_FRAME_RATE = 24, MEDIA_AUDIO_START_TIME = 0, MEDIA_AUDIO_SAMPLE_RATE = 48000, MEDIA_AUDIO_NUM_CHANNELS = 2 } } }, },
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
		Vortex_TrOut = Transform {
			Inputs = {
				Size = Input {
					SourceOp = "Vortex_TrOutSize",
					Source = "Value",
				},
				Angle = Input {
					SourceOp = "Vortex_TrOutAngle",
					Source = "Value",
				},
				Edges = Input { Value = 3, },
				Input = Input {
					SourceOp = "MediaIn1",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 605, 115.5 } },
		},
		Vortex_TrOutSize = BezierSpline {
			SplineColor = { Red = 225, Green = 0, Blue = 225 },
			NameSet = true,
			KeyFrames = {
				[0] = { 1, RH = { 1.33333333333333, 1.08 }, Flags = { Linear = true } },
				[4] = { 1.24, LH = { 2.66666666666667, 1.16 }, RH = { 4.33333333333333, 1.26 }, Flags = { Linear = true } },
				[5] = { 1.3, LH = { 4.66666666666667, 1.28 }, RH = { 5.33333333333333, 1.24666666666667 }, Flags = { Linear = true } },
				[6] = { 1.14, LH = { 5.66666666666667, 1.19333333333333 }, RH = { 6.33333333333333, 1.16666666666667 }, Flags = { Linear = true } },
				[7] = { 1.22, LH = { 6.66666666666667, 1.19333333333333 }, Flags = { Linear = true } }
			}
		},
		Vortex_TrOutAngle = BezierSpline {
			SplineColor = { Red = 14, Green = 221, Blue = 144 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 0, RH = { 0.666666666666667, -4.66666666666667 }, Flags = { Linear = true } },
				[2] = { -14, LH = { 1.33333333333333, -9.33333333333333 }, RH = { 2.66666666666667, -21.3333333333333 }, Flags = { Linear = true } },
				[4] = { -36, LH = { 3.33333333333333, -28.6666666666667 }, RH = { 4.33333333333333, -38 }, Flags = { Linear = true } },
				[5] = { -42, LH = { 4.66666666666667, -40 }, RH = { 5.33333333333333, -34 }, Flags = { Linear = true } },
				[6] = { -18, LH = { 5.66666666666667, -26 }, RH = { 6.33333333333333, -21.3333333333333 }, Flags = { Linear = true } },
				[7] = { -28, LH = { 6.66666666666667, -24.6666666666667 }, Flags = { Linear = true } }
			}
		},
		Vortex_Cut = Dissolve {
			Transitions = {
				[0] = "DFTDissolve"
			},
			Inputs = {
				ProcessLayers = Input { Value = FuID { ":All" }, },
				Mix = Input {
					SourceOp = "Vortex_CutBackgroundForeground",
					Source = "Value",
				},
				Background = Input {
					SourceOp = "Vortex_SpinBlur_Out",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "Vortex_SpinBlur_In",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 440, 247.5 } },
		},
		Vortex_CutBackgroundForeground = BezierSpline {
			SplineColor = { Red = 131, Green = 88, Blue = 251 },
			CtrlWZoom = false,
			NameSet = true,
			KeyFrames = {
				[0] = { 1, RH = { 2.33333333333333, 0.666666666666667 }, Flags = { Linear = true } },
				[7] = { 0, LH = { 4.66666666666667, 0.333333333333333 }, RH = { 7.33333333333333, 0.333333333333333 }, Flags = { Linear = true } },
				[8] = { 1, LH = { 7.66666666666667, 0.666666666666667 }, Flags = { Linear = true } }
			}
		},
		Vortex_Invert = ColorGain {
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
					SourceOp = "Vortex_Warp",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 440, 379.5 } },
		}
	}
}