object Form2: TForm2
  Left = 0
  Top = 0
  Caption = 'Form2'
  ClientHeight = 787
  ClientWidth = 1233
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 15
  object PageControl1: TPageControl
    Left = -8
    Top = 0
    Width = 1321
    Height = 779
    ActivePage = TabSheet3
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = 'IIR Filter'
      object Label1: TLabel
        Left = 16
        Top = 458
        Width = 35
        Height = 15
        Caption = 'r Value'
      end
      object Label3: TLabel
        Left = 16
        Top = 515
        Width = 61
        Height = 15
        Caption = 'Theta Value'
      end
      object Label4: TLabel
        Left = 231
        Top = 485
        Width = 34
        Height = 15
        Caption = 'Label4'
      end
      object Label5: TLabel
        Left = 231
        Top = 542
        Width = 34
        Height = 15
        Caption = 'Label5'
      end
      object Button1: TButton
        Left = 16
        Top = 17
        Width = 105
        Height = 33
        Caption = 'Load Data'
        TabOrder = 0
        OnClick = Button1Click
      end
      object Chart1: TChart
        Left = 16
        Top = 56
        Width = 841
        Height = 250
        Legend.CheckBoxes = True
        Title.Text.Strings = (
          'ECG Raw Signal')
        BottomAxis.Title.Caption = 'Time (s)'
        LeftAxis.Title.Caption = 'Amplitudde (mV)'
        View3D = False
        TabOrder = 1
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object Series1: TLineSeries
          HoverElement = [heCurrent]
          Legend.Text = 'ECG Signal (Raw)'
          LegendTitle = 'ECG Signal (Raw)'
          Brush.BackColor = clDefault
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
        object Series7: TLineSeries
          HoverElement = [heCurrent]
          Legend.Text = 'ECG Signal (DC Removed)'
          LegendTitle = 'ECG Signal (DC Removed)'
          Brush.BackColor = clDefault
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
      object Button3: TButton
        Left = 16
        Top = 700
        Width = 121
        Height = 29
        Caption = 'Enter'
        TabOrder = 2
      end
      object Chart3: TChart
        Left = 766
        Top = 325
        Width = 458
        Height = 250
        Legend.Visible = False
        Title.Text.Strings = (
          'Filtered ECG Signal')
        BottomAxis.Title.Caption = 'Time (s)'
        LeftAxis.Title.Caption = 'Amplitude (mV)'
        View3D = False
        TabOrder = 3
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object Series3: TLineSeries
          HoverElement = [heCurrent]
          Brush.BackColor = clDefault
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
      object Chart2: TChart
        Left = 872
        Top = 56
        Width = 352
        Height = 250
        Legend.Visible = False
        Title.Text.Strings = (
          'Discrete Fourier Transform')
        BottomAxis.Title.Caption = 'Frequency (Hz)'
        LeftAxis.Title.Caption = 'Magnitude'
        View3D = False
        TabOrder = 4
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object Series2: TLineSeries
          HoverElement = [heCurrent]
          Brush.BackColor = clDefault
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
      object Button2: TButton
        Left = 872
        Top = 18
        Width = 113
        Height = 32
        Caption = 'DFT Analysis'
        TabOrder = 5
        OnClick = Button2Click
      end
      object BitBtn3: TBitBtn
        Left = 16
        Top = 669
        Width = 75
        Height = 25
        Kind = bkClose
        NumGlyphs = 2
        TabOrder = 6
      end
      object RadioGroup1: TRadioGroup
        Left = 16
        Top = 312
        Width = 185
        Height = 137
        Caption = 'RadioGroup1'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Yu Gothic'
        Font.Style = [fsBold]
        Items.Strings = (
          'LPF'
          'HPF'
          'BPF'
          'BSF')
        ParentFont = False
        TabOrder = 7
        OnClick = RadioGroup1Click
      end
      object Chart7: TChart
        Left = 280
        Top = 325
        Width = 480
        Height = 404
        Legend.Visible = False
        Title.Text.Strings = (
          'TChart')
        View3D = False
        TabOrder = 8
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object Series9: TLineSeries
          HoverElement = [heCurrent]
          SeriesColor = clBlack
          Brush.BackColor = clDefault
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
        object Series17: TLineSeries
          HoverElement = [heCurrent]
          SeriesColor = clBlack
          Brush.BackColor = clDefault
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
        object Series18: TPointSeries
          HoverElement = [heCurrent]
          ClickableLine = False
          Pointer.InflateMargins = True
          Pointer.Style = psDiagCross
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
        object Series19: TPointSeries
          HoverElement = [heCurrent]
          ClickableLine = False
          Pointer.InflateMargins = True
          Pointer.Style = psDiagCross
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
        object Series20: TPointSeries
          HoverElement = [heCurrent]
          ClickableLine = False
          Pointer.InflateMargins = True
          Pointer.Style = psCircle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
        object Series21: TPointSeries
          HoverElement = [heCurrent]
          ClickableLine = False
          Pointer.InflateMargins = True
          Pointer.Style = psCircle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
        object Series22: TLineSeries
          HoverElement = [heCurrent]
          SeriesColor = clBlack
          Brush.BackColor = clDefault
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
        object Series23: TLineSeries
          HoverElement = [heCurrent]
          SeriesColor = clBlack
          Brush.BackColor = clDefault
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
      object ScrollBar1: TScrollBar
        Left = 16
        Top = 479
        Width = 209
        Height = 26
        Max = 999
        PageSize = 0
        TabOrder = 9
        OnChange = ScrollBar1Change
      end
      object ScrollBar2: TScrollBar
        Left = 16
        Top = 536
        Width = 209
        Height = 25
        Max = 180
        PageSize = 0
        TabOrder = 10
        OnChange = ScrollBar2Change
      end
      object ListBox1: TListBox
        Left = 766
        Top = 581
        Width = 458
        Height = 148
        ItemHeight = 15
        TabOrder = 11
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'FIR Filter'
      ImageIndex = 1
      object Label2: TLabel
        Left = 13
        Top = 341
        Width = 32
        Height = 21
        Caption = 'M ='
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Yu Gothic'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Chart5: TChart
        Left = 16
        Top = 13
        Width = 825
        Height = 252
        Legend.CheckBoxes = True
        Title.Text.Strings = (
          'BPF Filtered Signal')
        BottomAxis.Title.Caption = 'Time (s)'
        LeftAxis.Title.Caption = 'Amplitude (mV)'
        View3D = False
        TabOrder = 0
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object Series5: TLineSeries
          HoverElement = [heCurrent]
          Legend.Text = 'ECG Signal (Raw)'
          LegendTitle = 'ECG Signal (Raw)'
          Brush.BackColor = clDefault
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
        object Series8: TLineSeries
          HoverElement = [heCurrent]
          Legend.Text = 'ECG Signal (DC Removed)'
          LegendTitle = 'ECG Signal (DC Removed)'
          Brush.BackColor = clDefault
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
      object Button4: TButton
        Left = 16
        Top = 500
        Width = 129
        Height = 26
        Caption = 'Enter'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Yu Gothic'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = Button4Click
      end
      object Edit2: TEdit
        Left = 68
        Top = 280
        Width = 121
        Height = 23
        TabOrder = 2
        Text = 'Edit2'
      end
      object Edit3: TEdit
        Left = 68
        Top = 309
        Width = 121
        Height = 23
        TabOrder = 3
        Text = 'Edit3'
      end
      object StaticText3: TStaticText
        Left = 16
        Top = 280
        Width = 46
        Height = 23
        Caption = 'FcL ='
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Yu Gothic'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 4
      end
      object StaticText4: TStaticText
        Left = 13
        Top = 309
        Width = 49
        Height = 23
        Caption = 'FcH ='
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Yu Gothic'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 5
      end
      object BitBtn2: TBitBtn
        Left = 16
        Top = 532
        Width = 75
        Height = 25
        Kind = bkClose
        NumGlyphs = 2
        TabOrder = 6
      end
      object Chart4: TChart
        Left = 856
        Top = 13
        Width = 369
        Height = 252
        Legend.Visible = False
        Title.Text.Strings = (
          'TChart')
        View3D = False
        TabOrder = 7
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object Series4: TLineSeries
          HoverElement = [heCurrent]
          Brush.BackColor = clDefault
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
      object RadioGroup2: TRadioGroup
        Left = 16
        Top = 367
        Width = 173
        Height = 127
        Caption = 'RadioGroup2'
        Items.Strings = (
          'LPF'
          'HPF'
          'BPF'
          'BSF')
        TabOrder = 8
        OnClick = RadioGroup2Click
      end
      object Chart6: TChart
        Left = 232
        Top = 294
        Width = 993
        Height = 250
        Legend.Visible = False
        Title.Text.Strings = (
          'TChart')
        View3D = False
        TabOrder = 9
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object Series6: TLineSeries
          HoverElement = [heCurrent]
          Brush.BackColor = clDefault
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
      object Edit5: TEdit
        Left = 68
        Top = 338
        Width = 121
        Height = 23
        TabOrder = 10
        Text = 'Edit5'
      end
    end
    object TabSheet3: TTabSheet
      Caption = 'Segmentation'
      ImageIndex = 2
      object Chart9: TChart
        Left = 24
        Top = 24
        Width = 505
        Height = 169
        Legend.Visible = False
        Title.Text.Strings = (
          'One Cycle of ECG Signal')
        BottomAxis.Title.Caption = 'Time (s)'
        LeftAxis.Title.Caption = 'Amplitude (mV)'
        View3D = False
        TabOrder = 0
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object Series10: TLineSeries
          HoverElement = [heCurrent]
          Brush.BackColor = clDefault
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
      object Button9: TButton
        Left = 1071
        Top = 24
        Width = 161
        Height = 33
        Caption = 'Segmented Signal'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Yu Gothic'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = Button9Click
      end
      object Chart10: TChart
        Left = 24
        Top = 392
        Width = 505
        Height = 169
        Legend.Visible = False
        Title.Text.Strings = (
          'QRS Complex')
        BottomAxis.Title.Caption = 'Time (s)'
        LeftAxis.Title.Caption = 'Amplitude (mV)'
        View3D = False
        TabOrder = 2
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object Series12: TLineSeries
          HoverElement = [heCurrent]
          Brush.BackColor = clDefault
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
      object Chart11: TChart
        Left = 552
        Top = 24
        Width = 505
        Height = 169
        Legend.Visible = False
        Title.Text.Strings = (
          'T Wave')
        BottomAxis.Title.Caption = 'Time (s)'
        LeftAxis.Title.Caption = 'Amplitude (mV)'
        View3D = False
        TabOrder = 3
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object Series13: TLineSeries
          HoverElement = [heCurrent]
          Brush.BackColor = clDefault
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
      object Chart12: TChart
        Left = 24
        Top = 208
        Width = 505
        Height = 170
        Legend.Visible = False
        Title.Text.Strings = (
          'P Wave')
        BottomAxis.Title.Caption = 'Time (s)'
        LeftAxis.Title.Caption = 'Amplitude (mV)'
        View3D = False
        TabOrder = 4
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object Series11: TLineSeries
          HoverElement = [heCurrent]
          Brush.BackColor = clDefault
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
      object Chart13: TChart
        Left = 552
        Top = 208
        Width = 505
        Height = 353
        Legend.CheckBoxes = True
        Title.Text.Strings = (
          'DFT Analysis on ECG Morphology')
        BottomAxis.Title.Caption = 'Frequency (Hz)'
        LeftAxis.Title.Caption = 'Magnitude'
        View3D = False
        TabOrder = 5
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 13
        object Series14: TBarSeries
          HoverElement = []
          Legend.Text = 'P Wave'
          LegendTitle = 'P Wave'
          BarBrush.BackColor = clDefault
          Marks.Visible = False
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Bar'
          YValues.Order = loNone
        end
        object Series15: TBarSeries
          HoverElement = []
          Legend.Text = 'QRS Complex'
          LegendTitle = 'QRS Complex'
          BarBrush.BackColor = clDefault
          Marks.Visible = False
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Bar'
          YValues.Order = loNone
        end
        object Series16: TBarSeries
          HoverElement = []
          Legend.Text = 'T Wave'
          LegendTitle = 'T Wave'
          BarBrush.BackColor = clDefault
          Marks.Visible = False
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Bar'
          YValues.Order = loNone
        end
      end
      object Button10: TButton
        Left = 1071
        Top = 63
        Width = 161
        Height = 34
        Caption = 'DFT Analysis'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Yu Gothic'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 6
        OnClick = Button10Click
      end
      object BitBtn1: TBitBtn
        Left = 1071
        Top = 103
        Width = 75
        Height = 25
        Kind = bkClose
        NumGlyphs = 2
        TabOrder = 7
      end
      object ListBox2: TListBox
        Left = 24
        Top = 576
        Width = 1033
        Height = 153
        ItemHeight = 15
        TabOrder = 8
      end
    end
  end
  object OpenDialog1: TOpenDialog
    Left = 48
    Top = 904
  end
end
