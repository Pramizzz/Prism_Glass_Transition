{
	Tools = ordered() {
		Imp_Transform_In = Transform {
			Inputs = {
				Center = Input {
					SourceOp = "Path4",
					Source = "Position",
				},
				Size = Input {
					SourceOp = "Imp_Transform_InSize",
					Source = "Value",
				},
				Angle = Input {
					SourceOp = "Imp_Transform_InAngle",
					Source = "Value",
				},
				Edges = Input { Value = 3, },
				Input = Input {
					SourceOp = "MediaIn1",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 1210, -16.5 } },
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
							{ Linear = true, LockY = true, X = 0, Y = 0, RX = -0.02, RY = 0 },
							{ Linear = true, LockY = true, X = -0.06, Y = 0, LX = 0.02, LY = 0, RX = 0.025, RY = 0 },
							{ Linear = true, LockY = true, X = 0.015, Y = 0, LX = -0.025, LY = 0, RX = -0.005, RY = 0 },
							{ Linear = true, LockY = true, X = 0, Y = 0, LX = 0.005, LY = 0 }
						}
					},
				}
			},
		},
		Path4Displacement = BezierSpline {
			SplineColor = { Red = 255, Green = 0, Blue = 255 },
			CtrlWZoom = false,
			KeyFrames = {
				[5] = { 0, RH = { 8.66666666666667, 0.133333333333333 }, Flags = { LockedY = true } },
				[16] = { 0.4, LH = { 12.3333333333333, 0.266666666666667 }, RH = { 17, 0.566666666666667 }, Flags = { Linear = true, LockedY = true } },
				[19] = { 0.9, LH = { 18, 0.733333333333333 }, RH = { 20.6666666666667, 0.933333333333333 }, Flags = { Linear = true, LockedY = true } },
				[24] = { 1, LH = { 22.3333333333333, 0.966666666666667 }, Flags = { Linear = true, LockedY = true } }
			}
		},
		Imp_Transform_InSize = BezierSpline {
			SplineColor = { Red = 225, Green = 0, Blue = 157 },
			CtrlWZoom = false,
			KeyFrames = {
				[5] = { 1, RH = { 8.66666666666667, 1.06 }, Flags = { Linear = true } },
				[16] = { 1.18, LH = { 12.3333333333333, 1.12 }, RH = { 17, 1.13333333333333 }, Flags = { Linear = true } },
				[19] = { 1.04, LH = { 18, 1.08666666666667 }, RH = { 20.6666666666667, 1.02666666666667 }, Flags = { Linear = true } },
				[24] = { 1, LH = { 22.3333333333333, 1.01333333333333 }, Flags = { Linear = true } }
			}
		},
		Imp_Transform_InAngle = BezierSpline {
			SplineColor = { Red = 14, Green = 221, Blue = 144 },
			CtrlWZoom = false,
			KeyFrames = {
				[5] = { 0, RH = { 8.66666666666667, 0.5 }, Flags = { Linear = true } },
				[16] = { 1.5, LH = { 12.3333333333333, 1 }, RH = { 17, 0.866666666666667 }, Flags = { Linear = true } },
				[19] = { -0.4, LH = { 18, 0.233333333333333 }, RH = { 20.6666666666667, -0.266666666666667 }, Flags = { Linear = true } },
				[24] = { 0, LH = { 22.3333333333333, -0.133333333333333 }, Flags = { Linear = true } }
			}
		},
		Imp_DirBlur_In = DirectionalBlur {
			CtrlWZoom = false,
			Inputs = {
				Type = Input { Value = 2, },
				Length = Input {
					SourceOp = "Imp_DirBlur_InLength",
					Source = "Value",
				},
				Input = Input {
					SourceOp = "Imp_Transform_In",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 1210, 49.5 } },
		},
		Imp_DirBlur_InLength = BezierSpline {
			SplineColor = { Red = 141, Green = 167, Blue = 243 },
			CtrlWZoom = false,
			KeyFrames = {
				[5] = { 0, RH = { 8.66666666666667, 0.12 }, Flags = { Linear = true } },
				[16] = { 0.36, LH = { 12.3333333333333, 0.24 }, RH = { 17, 0.3 }, Flags = { Linear = true } },
				[19] = { 0.18, LH = { 18, 0.24 }, RH = { 20.6666666666667, 0.12 }, Flags = { Linear = true } },
				[24] = { 0, LH = { 22.3333333333333, 0.06 }, Flags = { Linear = true } }
			}
		},
		MediaIn1 = MediaIn {
			ExtentSet = true,
			CustomData = { MediaProps = {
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
					MEDIA_MARK_OUT = 21,
					MEDIA_NAME = "Adjustment Clip",
					MEDIA_NUM_FRAMES = 22,
					MEDIA_PAR = 1,
					MEDIA_SRC_FRAME_RATE = 24,
					MEDIA_START_FRAME = 0,
					MEDIA_WIDTH = 1920,
				}, },
			Inputs = {
				GlobalOut = Input { Value = 21, },
				AudioTrack = Input { Value = FuID { "Timeline Audio" }, },
				Layer = Input { Value = "0", },
				ClipTimeEnd = Input { Value = 21, },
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
			ViewInfo = OperatorInfo { Pos = { 1320, -115.5 } },
			Version = 1
		},
		Left = AudioDisplay {
			CtrlWZoom = false,
		},
		Right = AudioDisplay {
			CtrlWZoom = false,
		},
		Imp_ZoomBlur_In = DirectionalBlur {
			Inputs = {
				Type = Input { Value = 2, },
				Length = Input {
					SourceOp = "Imp_ZoomBlur_InLength",
					Source = "Value",
				},
				Input = Input {
					SourceOp = "Imp_DirBlur_In",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 1210, 115.5 } },
		},
		Imp_ZoomBlur_InLength = BezierSpline {
			SplineColor = { Red = 141, Green = 167, Blue = 243 },
			CtrlWZoom = false,
			KeyFrames = {
				[5] = { 0, RH = { 8.66666666666667, 0.0833333333333333 }, Flags = { Linear = true } },
				[16] = { 0.25, LH = { 12.3333333333333, 0.166666666666667 }, RH = { 17, 0.2 }, Flags = { Linear = true } },
				[19] = { 0.1, LH = { 18, 0.15 }, RH = { 20.6666666666667, 0.0666666666666667 }, Flags = { Linear = true } },
				[24] = { 0, LH = { 22.3333333333333, 0.0333333333333333 }, Flags = { Linear = true } }
			}
		},
		Imp_Transform_Out = Transform {
			Inputs = {
				Center = Input {
					SourceOp = "Path3",
					Source = "Position",
				},
				Size = Input {
					SourceOp = "Imp_Transform_OutSize",
					Source = "Value",
				},
				Angle = Input {
					SourceOp = "Imp_Transform_OutAngle",
					Source = "Value",
				},
				Edges = Input { Value = 3, },
				Input = Input {
					SourceOp = "MediaIn1",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 1430, -16.5 } },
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
							{ Linear = true, LockY = true, X = 0, Y = 0, RX = 0.02, RY = 0 },
							{ Linear = true, LockY = true, X = 0.0600000000000001, Y = 0, LX = -0.02, LY = 0, RX = -0.02, RY = 0 },
							{ Linear = true, LockY = true, X = 0, Y = 0, LX = 0.02, LY = 0, RX = 0.02, RY = -0.00166666666666667 },
							{ Linear = true, LockY = true, X = 0.0600000000000001, Y = -0.005, LX = -0.02, LY = 0.00166666666666667, RX = -0.0466666666666667, RY = 0.00333333333333334 },
							{ Linear = true, LockY = true, X = -0.08, Y = 0.005, LX = 0.0466666666666667, LY = -0.00333333333333334, RX = 0.0266666666666667, RY = -0.00166666666666667 },
							{ Linear = true, LockY = true, X = 0, Y = 0, LX = -0.0266666666666667, LY = 0.00166666666666667, RX = 0.0166666666666667, RY = 0 },
							{ Linear = true, LockY = true, X = 0.05, Y = 0, LX = -0.0166666666666667, LY = 0 }
						}
					},
				}
			},
		},
		Path3Displacement = BezierSpline {
			SplineColor = { Red = 255, Green = 0, Blue = 255 },
			CtrlWZoom = false,
			KeyFrames = {
				[0] = { 0, RH = { 1.33333333333333, 0.0443733721979957 }, Flags = { Linear = true, LockedY = true } },
				[4] = { 0.133120116593987, LH = { 2.66666666666667, 0.0887467443959913 }, RH = { 4.33333333333333, 0.177493488791983 }, Flags = { Linear = true, LockedY = true } },
				[5] = { 0.266240233187974, LH = { 4.66666666666667, 0.221866860989978 }, RH = { 6, 0.310767413029817 }, Flags = { Linear = true, LockedY = true } },
				[8] = { 0.399821772713503, LH = { 7, 0.35529459287166 }, RH = { 9, 0.503623432350699 }, Flags = { Linear = true, LockedY = true } },
				[11] = { 0.71122675162509, LH = { 10, 0.607425091987894 }, RH = { 12, 0.770506690918397 }, Flags = { Linear = true, LockedY = true } },
				[14] = { 0.889066569505011, LH = { 13, 0.829786630211704 }, RH = { 14.3333333333333, 0.926044379670007 }, Flags = { Linear = true, LockedY = true } },
				[15] = { 1, LH = { 14.6666666666667, 0.963022189835004 }, Flags = { Linear = true, LockedY = true } }
			}
		},
		Imp_Transform_OutSize = BezierSpline {
			SplineColor = { Red = 225, Green = 0, Blue = 157 },
			CtrlWZoom = false,
			KeyFrames = {
				[0] = { 1, RH = { 1.33333333333333, 1.04 }, Flags = { Linear = true } },
				[4] = { 1.12, LH = { 2.66666666666667, 1.08 }, RH = { 4.33333333333333, 1.08 }, Flags = { Linear = true } },
				[5] = { 1, LH = { 4.66666666666667, 1.04 }, RH = { 7, 1.02666666666667 }, Flags = { Linear = true } },
				[11] = { 1.08, LH = { 9, 1.05333333333333 }, RH = { 12, 1.06 }, Flags = { Linear = true } },
				[14] = { 1.02, LH = { 13, 1.04 }, RH = { 14.3333333333333, 1.06333333333333 }, Flags = { Linear = true } },
				[15] = { 1.15, LH = { 14.6666666666667, 1.10666666666667 }, Flags = { Linear = true } }
			}
		},
		Imp_Transform_OutAngle = BezierSpline {
			SplineColor = { Red = 14, Green = 221, Blue = 144 },
			CtrlWZoom = false,
			KeyFrames = {
				[0] = { 0, RH = { 1.33333333333333, -0.6 }, Flags = { Linear = true } },
				[4] = { -1.8, LH = { 2.66666666666667, -1.2 }, RH = { 4.33333333333333, -1.2 }, Flags = { Linear = true } },
				[5] = { 0, LH = { 4.66666666666667, -0.6 }, RH = { 7, 0.5 }, Flags = { Linear = true } },
				[11] = { 1.5, LH = { 9, 1 }, RH = { 12, 1 }, Flags = { Linear = true } },
				[14] = { 0, LH = { 13, 0.5 }, RH = { 14.3333333333333, -0.5 }, Flags = { Linear = true } },
				[15] = { -1.5, LH = { 14.6666666666667, -1 }, Flags = { Linear = true } }
			}
		},
		Imp_DirBlur_Out = DirectionalBlur {
			Inputs = {
				Type = Input { Value = 2, },
				Length = Input {
					SourceOp = "Imp_DirBlur_OutLength",
					Source = "Value",
				},
				Input = Input {
					SourceOp = "Imp_Transform_Out",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 1430, 49.5 } },
		},
		Imp_DirBlur_OutLength = BezierSpline {
			SplineColor = { Red = 141, Green = 167, Blue = 243 },
			CtrlWZoom = false,
			KeyFrames = {
				[0] = { 0, RH = { 1.33333333333333, 0.116666666666667 }, Flags = { Linear = true } },
				[4] = { 0.35, LH = { 2.66666666666667, 0.233333333333333 }, RH = { 4.33333333333333, 0.233333333333333 }, Flags = { Linear = true } },
				[5] = { 0, LH = { 4.66666666666667, 0.116666666666667 }, RH = { 6, 0.116666666666667 }, Flags = { Linear = true } },
				[8] = { 0.35, LH = { 7, 0.233333333333333 }, RH = { 9, 0.316666666666667 }, Flags = { Linear = true } },
				[11] = { 0.25, LH = { 10, 0.283333333333333 }, RH = { 12, 0.166666666666667 }, Flags = { Linear = true } },
				[14] = { 0, LH = { 13, 0.0833333333333333 }, RH = { 14.3333333333333, 0.0733333333333333 }, Flags = { Linear = true } },
				[15] = { 0.22, LH = { 14.6666666666667, 0.146666666666667 }, Flags = { Linear = true } }
			}
		},
		Imp_ZoomBlur_Out = DirectionalBlur {
			Inputs = {
				Type = Input { Value = 2, },
				Length = Input {
					SourceOp = "Imp_ZoomBlur_OutLength",
					Source = "Value",
				},
				Input = Input {
					SourceOp = "Imp_DirBlur_Out",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 1430, 115.5 } },
		},
		Imp_ZoomBlur_OutLength = BezierSpline {
			SplineColor = { Red = 141, Green = 167, Blue = 243 },
			CtrlWZoom = false,
			KeyFrames = {
				[0] = { 0, RH = { 1.33333333333333, 0.0466666666666667 }, Flags = { Linear = true } },
				[4] = { 0.14, LH = { 2.66666666666667, 0.0933333333333333 }, RH = { 4.33333333333333, 0.0933333333333334 }, Flags = { Linear = true } },
				[5] = { 0, LH = { 4.66666666666667, 0.0466666666666667 }, RH = { 6, 0.06 }, Flags = { Linear = true } },
				[8] = { 0.18, LH = { 7, 0.12 }, RH = { 10, 0.12 }, Flags = { Linear = true } },
				[14] = { 0, LH = { 12, 0.06 }, RH = { 14.3333333333333, 0.08 }, Flags = { Linear = true } },
				[15] = { 0.24, LH = { 14.6666666666667, 0.16 }, Flags = { Linear = true } }
			}
		},
		Imp_Cut = Dissolve {
			Transitions = {
				[0] = "DFTDissolve"
			},
			Inputs = {
				ProcessLayers = Input { Value = FuID { ":All" }, },
				Mix = Input {
					SourceOp = "Imp_CutBackgroundForeground",
					Source = "Value",
				},
				Background = Input {
					SourceOp = "Imp_ZoomBlur_Out",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "Imp_ZoomBlur_In",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 1320, 148.5 } },
		},
		Imp_CutBackgroundForeground = BezierSpline {
			SplineColor = { Red = 131, Green = 88, Blue = 251 },
			CtrlWZoom = false,
			KeyFrames = {
				[5] = { 1, RH = { 8.33333333333333, 0.666666666666667 }, Flags = { Linear = true } },
				[15] = { 0, LH = { 11.6666666666667, 0.333333333333333 }, RH = { 15.3333333333333, 0.333333333333333 }, Flags = { Linear = true } },
				[16] = { 1, LH = { 15.6666666666667, 0.666666666666667 }, Flags = { Linear = true } }
			}
		},
		Imp_XRay_Invert = ColorGain {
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
					SourceOp = "Imp_Cut",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 1210, 181.5 } },
		},
		Imp_XRay_Switch = Dissolve {
			Transitions = {
				[0] = "DFTDissolve"
			},
			Inputs = {
				ProcessLayers = Input { Value = FuID { ":All" }, },
				Mix = Input {
					SourceOp = "Imp_XRay_SwitchBackgroundForeground",
					Source = "Value",
				},
				Background = Input {
					SourceOp = "Imp_Cut",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "Imp_XRay_Contrast",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 1375, 247.5 } },
		},
		Imp_XRay_SwitchBackgroundForeground = BezierSpline {
			SplineColor = { Red = 131, Green = 88, Blue = 251 },
			CtrlWZoom = false,
			KeyFrames = {
				[7] = { 0, RH = { 7.33333333333333, 0.333333333333333 } },
				[8] = { 1, LH = { 7.66666666666667, 0.666666666666667 }, RH = { 8.33333333333333, 0.666666666666667 }, Flags = { Linear = true } },
				[9] = { 0, LH = { 8.66666666666667, 0.333333333333333 }, RH = { 10.3333333333333, 0 }, Flags = { Linear = true } },
				[13] = { 0, LH = { 11.6666666666667, 0 }, RH = { 13.3333333333333, 0.333333333333333 }, Flags = { Linear = true } },
				[14] = { 1, LH = { 13.6666666666667, 0.666666666666667 }, RH = { 14.3333333333333, 0.666666666666667 }, Flags = { Linear = true } },
				[15] = { 0, LH = { 14.6666666666667, 0.333333333333333 }, RH = { 15.3333333333333, 0.333333333333333 }, Flags = { Linear = true } },
				[16] = { 1, LH = { 15.6666666666667, 0.666666666666667 }, RH = { 16.3333333333333, 0.666666666666667 }, Flags = { Linear = true } },
				[17] = { 0, LH = { 16.6666666666667, 0.333333333333333 }, Flags = { Linear = true } }
			}
		},
		Imp_XRay_Contrast = ColorCorrector {
			Inputs = {
				MasterRGBContrast = Input { Value = 1.65, },
				MasterRGBGain = Input { Value = 1.25, },
				MasterRGBGamma = Input { Value = 0.72, },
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
					SourceOp = "Imp_XRay_Invert",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 1210, 247.5 } },
		},
		Imp_Chroma_B = Transform {
			Inputs = {
				Center = Input {
					SourceOp = "Path6",
					Source = "Position",
				},
				Edges = Input { Value = 3, },
				Input = Input {
					SourceOp = "Imp_XRay_Switch",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 1265, 313.5 } },
		},
		Path6 = Path {
			DrawMode = "InsertAndModify",
			CtrlWZoom = false,
			Inputs = {
				Displacement = Input {
					SourceOp = "Path6Displacement",
					Source = "Value",
				},
				PolyLine = Input {
					Value = Polyline {
						Points = {
							{ Linear = true, LockY = true, X = 0, Y = 0, RX = 0, RY = 0 },
							{ Linear = true, LockY = true, X = 0, Y = 0, LX = 0, LY = 0, RX = 0.00600000000000001, RY = 0 },
							{ Linear = true, LockY = true, X = 0.018, Y = 0, LX = -0.00600000000000001, LY = 0, RX = -0.001, RY = 0 },
							{ Linear = true, LockY = true, X = 0.015, Y = 0, LX = 0.001, LY = 0, RX = 0.00233333333333334, RY = 0 },
							{ Linear = true, LockY = true, X = 0.022, Y = 0, LX = -0.00233333333333334, LY = 0, RX = -0.00733333333333334, RY = 0 },
							{ Linear = true, LockY = true, X = 0, Y = 0, LX = 0.00733333333333334, LY = 0 }
						}
					},
				}
			},
		},
		Path6Displacement = BezierSpline {
			SplineColor = { Red = 255, Green = 0, Blue = 255 },
			CtrlWZoom = false,
			KeyFrames = {
				[5] = { 0, RH = { 5.33333333333333, 0 }, Flags = { LockedY = true } },
				[6] = { 0, LH = { 5.66666666666667, 0 }, RH = { 6.66666666666667, 0.12 }, Flags = { Linear = true, LockedY = true } },
				[8] = { 0.36, LH = { 7.33333333333333, 0.24 }, RH = { 10, 0.38 }, Flags = { Linear = true, LockedY = true } },
				[14] = { 0.42, LH = { 12, 0.4 }, RH = { 14.6666666666667, 0.466666666666667 }, Flags = { Linear = true, LockedY = true } },
				[16] = { 0.56, LH = { 15.3333333333333, 0.513333333333333 }, RH = { 17.3333333333333, 0.706666666666667 }, Flags = { Linear = true, LockedY = true } },
				[20] = { 1, LH = { 18.6666666666667, 0.853333333333333 }, Flags = { Linear = true, LockedY = true } }
			}
		},
		Imp_Chroma_R = Transform {
			Inputs = {
				Center = Input {
					SourceOp = "Path5",
					Source = "Position",
				},
				Edges = Input { Value = 3, },
				Input = Input {
					SourceOp = "Imp_XRay_Switch",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 1485, 313.5 } },
		},
		Path5 = Path {
			DrawMode = "InsertAndModify",
			CtrlWZoom = false,
			Inputs = {
				Displacement = Input {
					SourceOp = "Path5Displacement",
					Source = "Value",
				},
				PolyLine = Input {
					Value = Polyline {
						Points = {
							{ Linear = true, LockY = true, X = 0, Y = 0, RX = 0, RY = 0 },
							{ Linear = true, LockY = true, X = 0, Y = 0, LX = 0, LY = 0, RX = -0.00600000000000001, RY = 0 },
							{ Linear = true, LockY = true, X = -0.018, Y = 0, LX = 0.00600000000000001, LY = 0, RX = 0.001, RY = 0 },
							{ Linear = true, LockY = true, X = -0.015, Y = 0, LX = -0.001, LY = 0, RX = -0.00233333333333334, RY = 0 },
							{ Linear = true, LockY = true, X = -0.022, Y = 0, LX = 0.00233333333333334, LY = 0, RX = 0.00733333333333334, RY = 0 },
							{ Linear = true, LockY = true, X = 0, Y = 0, LX = -0.00733333333333334, LY = 0 }
						}
					},
				}
			},
		},
		Path5Displacement = BezierSpline {
			SplineColor = { Red = 255, Green = 0, Blue = 255 },
			CtrlWZoom = false,
			KeyFrames = {
				[5] = { 0, RH = { 5.33333333333333, 0 }, Flags = { LockedY = true } },
				[6] = { 0, LH = { 5.66666666666667, 0 }, RH = { 6.66666666666667, 0.12 }, Flags = { Linear = true, LockedY = true } },
				[8] = { 0.36, LH = { 7.33333333333333, 0.24 }, RH = { 10, 0.38 }, Flags = { Linear = true, LockedY = true } },
				[14] = { 0.42, LH = { 12, 0.4 }, RH = { 14.6666666666667, 0.466666666666667 }, Flags = { Linear = true, LockedY = true } },
				[16] = { 0.56, LH = { 15.3333333333333, 0.513333333333333 }, RH = { 17.3333333333333, 0.706666666666667 }, Flags = { Linear = true, LockedY = true } },
				[20] = { 1, LH = { 18.6666666666667, 0.853333333333333 }, Flags = { Linear = true, LockedY = true } }
			}
		},
		Imp_Chroma_CombineR = ChannelBoolean {
			Inputs = {
				Background = Input {
					SourceOp = "Imp_XRay_Switch",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "Imp_Chroma_R",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 1430, 379.5 } },
		},
		Imp_Chroma_Out = ChannelBoolean {
			Inputs = {
				ToRed = Input { Value = 4, },
				ToGreen = Input { Value = 4, },
				ToAlpha = Input { Value = 4, },
				Background = Input {
					SourceOp = "Imp_Chroma_CombineR",
					Source = "Output",
				},
				Foreground = Input {
					SourceOp = "Imp_Chroma_B",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 1265, 445.5 } },
		},
		Imp_Final_Out = Transform {
			Inputs = {
				Center = Input {
					SourceOp = "Perturb2",
					Source = "Value",
				},
				Size = Input { Value = 1.03, },
				Edges = Input { Value = 3, },
				Input = Input {
					SourceOp = "Imp_Chroma_Out",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 1265, 511.5 } },
		},
		Perturb2 = PerturbPoint {
			CtrlWZoom = false,
			Inputs = {
				Strength = Input {
					SourceOp = "Perturb2Strength",
					Source = "Value",
				},
				Wobble = Input { Value = 2.5, },
				Speed = Input { Value = 12, }
			},
		},
		Perturb2Strength = BezierSpline {
			SplineColor = { Red = 242, Green = 58, Blue = 8 },
			KeyFrames = {
				[0] = { 0, RH = { 1.33333333333333, 0.00933333333333333 }, Flags = { Linear = true } },
				[4] = { 0.028, LH = { 2.66666666666667, 0.0186666666666667 }, RH = { 4.33333333333333, 0.352 }, Flags = { Linear = true } },
				[5] = { 1, LH = { 4.66666666666667, 0.676 }, RH = { 7, 0.680666666666667 }, Flags = { Linear = true } },
				[11] = { 0.042, LH = { 9, 0.361333333333333 }, RH = { 12.6666666666667, 0.0396666666666667 }, Flags = { Linear = true } },
				[16] = { 0.035, LH = { 14.3333333333333, 0.0373333333333333 }, RH = { 18.6666666666667, 0.0233333333333333 }, Flags = { Linear = true } },
				[24] = { 0, LH = { 21.3333333333333, 0.0116666666666667 }, Flags = { Linear = true } }
			}
		},
		MediaOut1 = MediaOut {
			Inputs = {
				Index = Input { Value = "0", },
				Input = Input {
					SourceOp = "Imp_Final_Out",
					Source = "Output",
				}
			},
			ViewInfo = OperatorInfo { Pos = { 1265, 577.5 } },
		}
	}
}