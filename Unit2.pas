unit Unit2;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, VclTee.TeeGDIPlus, VCLTee.TeEngine,
  VCLTee.Series, Vcl.ExtCtrls, VCLTee.TeeProcs, VCLTee.Chart, Vcl.StdCtrls, Math,
  Vcl.ComCtrls, Vcl.Buttons, System.UITypes;

type
  TForm2 = class(TForm)
    OpenDialog1: TOpenDialog;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    Button1: TButton;
    Chart1: TChart;
    Series1: TLineSeries;
    Button3: TButton;
    Chart3: TChart;
    Series3: TLineSeries;
    Chart2: TChart;
    Series2: TLineSeries;
    Button2: TButton;
    Chart5: TChart;
    Series5: TLineSeries;
    Button4: TButton;
    Edit2: TEdit;
    Edit3: TEdit;
    StaticText3: TStaticText;
    StaticText4: TStaticText;
    Chart9: TChart;
    Series10: TLineSeries;
    Button9: TButton;
    Chart10: TChart;
    Chart11: TChart;
    Chart12: TChart;
    Series11: TLineSeries;
    Series12: TLineSeries;
    Series13: TLineSeries;
    Chart13: TChart;
    Series14: TBarSeries;
    Series15: TBarSeries;
    Series16: TBarSeries;
    Button10: TButton;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    RadioGroup1: TRadioGroup;
    Chart4: TChart;
    Series4: TLineSeries;
    RadioGroup2: TRadioGroup;
    Chart6: TChart;
    Series6: TLineSeries;
    Edit5: TEdit;
    Label2: TLabel;
    Series7: TLineSeries;
    Series8: TLineSeries;
    Chart7: TChart;
    ScrollBar1: TScrollBar;
    ScrollBar2: TScrollBar;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Series9: TLineSeries;
    Series17: TLineSeries;
    Series18: TPointSeries;
    Series19: TPointSeries;
    Series20: TPointSeries;
    Series21: TPointSeries;
    Series22: TLineSeries;
    Series23: TLineSeries;
    ListBox1: TListBox;
    ListBox2: TListBox;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure DFTAnalysis(const ecg: array of Extended; out real_dft, imaj_dft, mag_dft: TArray<Extended>);
    procedure DCRemoval(const ecg: TArray<Extended>; out removedDC: TArray<Extended>);
    procedure ZeroPadded(const source_beat: TArray<Extended>; startTime_s, endTime_s: Extended; out padded_segment: TArray<Extended>);
    procedure FormCreate(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button9Click(Sender: TObject);
    procedure Button10Click(Sender: TObject);
    procedure RadioGroup1Click(Sender: TObject);
    procedure RadioGroup2Click(Sender: TObject);
    procedure UpdateFilterAndPlots;
    procedure UpdateUIControls;
    procedure Lingkaran;
    procedure Pole(AR, ATeta: Extended);
    procedure Zero;
    procedure SinyalOutput(AR, ATeta: Extended);
    procedure ScrollBar1Change(Sender: TObject);
    procedure ScrollBar2Change(Sender: TObject);
  private
    procedure CalculateSpectralMetrics(const Magnitudes: TArray<Extended>;
      fs: Integer; N_fft: Integer; out MPF, CF: Extended);
  public
  end;

var
  Form2: TForm2;
  fs : Integer;
  raw_data : TArray<Extended>;
  ecg_data : TArray<Extended>;
  time_data : TArray<Extended>;
  in_lpf : TArray<Extended>;
  lpf_data: TArray<Extended>;
  hpf_data : TArray<Extended>;
  bpf_data : TArray<Extended>;
  bsf_data : TArray<Extended>;
  lpf_fir : TArray<Extended>;
  hpf_fir : TArray<Extended>;
  bpf_fir : TArray<Extended>;
  bsf_fir : TArray<Extended>;
  real_dft, imaj_dft, mag_dft : TArray<Extended>;
  p_wave_signal: TArray<Extended>;
  qrs_complex_signal: TArray<Extended>;
  t_wave_signal: TArray<Extended>;
  one_beat_view_data: TArray<Extended>;
  y1, y2, y3, y4: array [0..45000] of extended;
  t, i: integer;
  b0, b1, b2, a1, a2: Extended;

implementation

{$R *.dfm}

procedure TForm2.FormCreate(Sender: TObject);
begin
  Edit2.text := '0';
  Edit3.text := '0';
  Edit5.text := '0';
end;

procedure TForm2.CalculateSpectralMetrics(const Magnitudes: TArray<Extended>;
  fs: Integer; N_fft: Integer; out MPF, CF: Extended);
var
  i: Integer;
  TotalPower, SumOfFreqPower, AccumulatedPower, TargetPower: Extended;
  Power: array of Extended;
  freq, f_prev, f_curr, acc_power_prev, power_needed, fraction: Extended;
  half_N: Integer;
begin
  MPF := 0;
  CF := 0;

  if (N_fft = 0) or (Length(Magnitudes) = 0) then
    Exit;

  half_N := N_fft div 2;
  if half_N <= 1 then
    Exit;

  SetLength(Power, half_N);
  for i := 0 to half_N - 1 do
  begin
    Power[i] := Sqr(Magnitudes[i]);
  end;

  Power[0] := 0;

  TotalPower := 0;
  for i := 1 to half_N - 1 do
  begin
    TotalPower := TotalPower + Power[i];
  end;

  if TotalPower = 0 then
    Exit;

  SumOfFreqPower := 0;
  for i := 1 to half_N - 1 do
  begin
    freq := i * fs / N_fft;
    SumOfFreqPower := SumOfFreqPower + (freq * Power[i]);
  end;
  MPF := SumOfFreqPower / TotalPower;

  TargetPower := TotalPower / 2.0;
  AccumulatedPower := 0;
  for i := 1 to half_N - 1 do
  begin
    AccumulatedPower := AccumulatedPower + Power[i];
    if AccumulatedPower >= TargetPower then
    begin
      f_curr := i * fs / N_fft;
      f_prev := (i - 1) * fs / N_fft;
      acc_power_prev := AccumulatedPower - Power[i];
      power_needed := TargetPower - acc_power_prev;

      if Power[i] > 0 then
      begin
        fraction := power_needed / Power[i];
        CF := f_prev + fraction * (f_curr - f_prev);
      end
      else
      begin
        CF := f_prev;
      end;
      Break;
    end;
  end;
end;

procedure TForm2.Button10Click(Sender: TObject);
var
  k, N, half_sample: Integer;
  local_real, local_imaj, local_mag: TArray<Extended>;
  mag, freq: Extended;
  P_MPF, P_CF, QRS_MPF, QRS_CF, T_MPF, T_CF: Extended;
begin
  Series14.Clear;
  Series15.Clear;
  Series16.Clear;

  P_MPF := 0; P_CF := 0;
  QRS_MPF := 0; QRS_CF := 0;
  T_MPF := 0; T_CF := 0;

  N := Length(p_wave_signal);
  if N > 0 then
  begin
    DFTAnalysis(p_wave_signal, local_real, local_imaj, local_mag);
    CalculateSpectralMetrics(local_mag, fs, N, P_MPF, P_CF);

    half_sample := N div 2;
    if half_sample > 0 then
    begin
        for k := half_sample to N - 1 do
        begin
          mag := local_mag[k];
          freq := (k - N) * fs / N;
          Series14.AddXY(freq, mag);
        end;
        for k := 1 to half_sample - 1 do
        begin
          mag := local_mag[k];
          freq := k * fs / N;
          Series14.AddXY(freq, mag);
        end;
    end;
    mag := local_mag[0];
    Series14.AddXY(0, mag);
  end;

  N := Length(qrs_complex_signal);
  if N > 0 then
  begin
    DFTAnalysis(qrs_complex_signal, local_real, local_imaj, local_mag);
    CalculateSpectralMetrics(local_mag, fs, N, QRS_MPF, QRS_CF);

    half_sample := N div 2;
    if half_sample > 0 then
    begin
        for k := half_sample to N - 1 do
        begin
          mag := local_mag[k];
          freq := (k - N) * fs / N;
          Series15.AddXY(freq, mag);
        end;
        for k := 1 to half_sample - 1 do
        begin
          mag := local_mag[k];
          freq := k * fs / N;
          Series15.AddXY(freq, mag);
        end;
    end;
    mag := local_mag[0];
    Series15.AddXY(0, mag);
  end;

  N := Length(t_wave_signal);
  if N > 0 then
  begin
    DFTAnalysis(t_wave_signal, local_real, local_imaj, local_mag);
    CalculateSpectralMetrics(local_mag, fs, N, T_MPF, T_CF);

    half_sample := N div 2;
    if half_sample > 0 then
    begin
        for k := half_sample to N - 1 do
        begin
          mag := local_mag[k];
          freq := (k - N) * fs / N;
          Series16.AddXY(freq, mag);
        end;
        for k := 1 to half_sample - 1 do
        begin
          mag := local_mag[k];
          freq := k * fs / N;
          Series16.AddXY(freq, mag);
        end;
    end;
    mag := local_mag[0];
    Series16.AddXY(0, mag);
  end;

  ListBox2.Clear;
  ListBox2.Items.Add('Spectral Metrics');
  ListBox2.Items.Add('-----------------------');
  ListBox2.Items.Add('P-Wave:');
  ListBox2.Items.Add(Format('  MPF: %.2f Hz', [P_MPF]));
  ListBox2.Items.Add(Format('  CF:  %.2f Hz', [P_CF]));
  ListBox2.Items.Add('');
  ListBox2.Items.Add('QRS-Complex:');
  ListBox2.Items.Add(Format('  MPF: %.2f Hz', [QRS_MPF]));
  ListBox2.Items.Add(Format('  CF:  %.2f Hz', [QRS_CF]));
  ListBox2.Items.Add('');
  ListBox2.Items.Add('T-Wave:');
  ListBox2.Items.Add(Format('  MPF: %.2f Hz', [T_MPF]));
  ListBox2.Items.Add(Format('  CF:  %.2f Hz', [T_CF]));
end;

procedure TForm2.Button1Click(Sender: TObject);
var
  i: Integer;
  line: string;
  columns: TArray<string>;
  oldFormatSettings: TFormatSettings;
  Data: TextFile;
begin
  SetLength(time_data, 0);
  SetLength(raw_data, 0);
  if OpenDialog1.Execute then
  begin
    AssignFile(Data, OpenDialog1.FileName);
    Reset(Data);
    oldFormatSettings := FormatSettings;
    FormatSettings.DecimalSeparator := '.';
    try
      while not Eof(Data) do
      begin
        ReadLn(Data, line);
        if line.Trim = '' then
        begin
          Continue;
        end;
        columns := line.Trim.Split([' ', #9], TStringSplitOptions.ExcludeEmpty);
        if Length(columns) < 2 then
        begin
          Continue;
        end;
        try
          SetLength(time_data, Length(time_data) + 1);
          SetLength(raw_data, Length(raw_data) + 1);
          time_data[High(time_data)] := StrToFloat(columns[0], FormatSettings);
          raw_data[High(raw_data)] := StrToFloat(columns[1], FormatSettings);
        except
          on E: Exception do
          begin
            ShowMessage('Error parsing line: ' + line + #13#10 + E.Message);
          end;
        end;
      end;
    finally
      FormatSettings := oldFormatSettings;
      CloseFile(Data);
    end;
    DCRemoval(raw_data, ecg_data);
  end;
  Series1.Clear;
  Series5.Clear;
  for i := 0 to Length(raw_data) - 1 do
  begin
    Series1.AddXY(time_data[i], raw_data[i]);
    Series5.AddXY(time_data[i], raw_data[i]);
  end;
end;

procedure TForm2.DFTAnalysis(const ecg: array of Extended; out real_dft, imaj_dft, mag_dft: TArray<Extended>);
var
  n, k, sampleCount: Integer;
  angle, s_real, s_imaj: Extended;
begin
  sampleCount := Length(ecg);
  SetLength(real_dft, sampleCount);
  SetLength(imaj_dft, sampleCount);
  SetLength(mag_dft, sampleCount);

  for k := 0 to sampleCount - 1 do
  begin
    s_real := 0;
    s_imaj := 0;
    for n := 0 to sampleCount - 1 do
    begin
      angle := 2 * Pi * k * n / sampleCount;
      s_real := s_real + ecg[n] * Cos(angle);
      s_imaj := s_imaj - ecg[n] * Sin(angle);
    end;
    real_dft[k] := s_real;
    imaj_dft[k] := s_imaj;
    mag_dft[k] := Sqrt(Sqr(s_real) + Sqr(s_imaj));
  end;
end;

procedure TForm2.DCRemoval(const ecg: TArray<Extended>; out removedDC: TArray<Extended>);
var
  n, sampleCount: Integer;
  dc: Extended;
begin
  sampleCount := Length(ecg);
  if sampleCount = 0 then
  begin
    SetLength(removedDC, 0);
    Exit;
  end;
  SetLength(removedDC, sampleCount);
  dc := 0;
  for n := 0 to sampleCount - 1 do
  begin
    dc := dc + ecg[n];
  end;
  dc := dc / sampleCount;
  for n := 0 to sampleCount - 1 do
  begin
    removedDC[n] := ecg[n] - dc;
  end;
end;

procedure TForm2.Button2Click(Sender: TObject);
var
  k, n, sampleCount, half_sample: Integer;
  s_real, s_imaj, omega, mag, freq: Extended;
begin
  fs := 360;
  sampleCount := Length(ecg_data);
  if sampleCount = 0 then
  begin
    Exit;
  end;

  SetLength(real_dft, sampleCount);
  SetLength(imaj_dft, sampleCount);

  for k := 0 to sampleCount - 1 do
  begin
    s_real := 0;
    s_imaj := 0;
    for n := 0 to sampleCount - 1 do
    begin
      omega := 2 * Pi * k * n / sampleCount;
      s_real := s_real + ecg_data[n] * Cos(omega);
      s_imaj := s_imaj - ecg_data[n] * Sin(omega);
    end;
    real_dft[k] := s_real;
    imaj_dft[k] := s_imaj;
  end;

  Series2.Clear;
  Series4.Clear;

  if sampleCount > 0 then
  begin
    half_sample := sampleCount div 2;

    for k := half_sample to sampleCount - 1 do
    begin
      mag := Sqrt(Sqr(real_dft[k]) + Sqr(imaj_dft[k]));
      freq := (k - sampleCount) * fs / sampleCount;
      Series2.AddXY(freq, mag);
      Series4.AddXY(freq, mag);
    end;

    for k := 1 to half_sample - 1 do
    begin
      mag := Sqrt(Sqr(real_dft[k]) + Sqr(imaj_dft[k]));
      freq := k * fs / sampleCount;
      Series2.AddXY(freq, mag);
      Series4.AddXY(freq, mag);
    end;

    mag := Sqrt(Sqr(real_dft[0]) + Sqr(imaj_dft[0]));
    Series2.AddXY(0, mag);
    Series4.AddXY(0, mag);
  end;
end;

procedure TForm2.Button4Click(Sender: TObject);
var
  fcl, fch : Extended;
  i, j, M, orde, sampleCount: Integer;
  Wcl, Wch : Extended;
  h_windowed: Extended;
  h_i: array [-1000..1000] of Extended;
  forward_filtering: TArray<Extended>;
  backward_filtering: TArray<Extended>;
  target_array: TArray<Extended>;
  h_sum, h_mean: Extended;
begin
  fs := 360;
  sampleCount := Length(raw_data);

  fcl := StrToFloat(Edit2.Text);
  fch := StrToFloat(Edit3.Text);
  orde := StrToInt(Edit5.Text);

  if not Odd(orde) then
  begin
    orde := orde + 1;
  end;
  M := (orde - 1) div 2;

  Wcl := (2 * Pi * fcl) / fs;
  Wch := (2 * Pi * fch) / fs;
  SetLength(forward_filtering, sampleCount);
  SetLength(backward_filtering, sampleCount);

  case RadioGroup2.ItemIndex of
    0:
    begin
      for i := -M to M do
      begin
        if i = 0 then
        begin
          h_i[i] := Wcl / Pi;
        end
        else
        begin
          h_i[i] := Sin(Wcl * i) / (i * Pi);
        end;
        h_windowed := 0.54 + 0.46 * Cos((i * Pi) / M);
        h_i[i] := h_i[i] * h_windowed;
      end;
      SetLength(lpf_fir, 0);
      target_array := lpf_fir;
    end;

    1:
    begin
      for i := -M to M do
      begin
        if i = 0 then
        begin
          h_i[i] := (Pi - Wch) / Pi;
        end
        else
        begin
          h_i[i] := -(Sin(Wch * i) / (i * Pi));
        end;
        h_windowed := 0.54 + 0.46 * Cos((i * Pi) / M);
        h_i[i] := h_i[i] * h_windowed;
      end;
      SetLength(hpf_fir, 0);
      target_array := hpf_fir;
    end;

    2:
    begin
      for i := -M to M do
      begin
        if i = 0 then
        begin
          h_i[i] := (Wch - Wcl) / Pi;
        end
        else
        begin
          h_i[i] := (Sin(Wch * i) / (i * Pi)) - (Sin(Wcl * i) / (i * Pi));
        end;
        h_windowed := 0.54 + 0.46 * Cos((i * Pi) / M);
        h_i[i] := h_i[i] * h_windowed;
      end;
      SetLength(bpf_fir, 0);
      target_array := bpf_fir;
    end;

    3:
    begin
      for i := -M to M do
      begin
        if i = 0 then
        begin
          h_i[i] := (Pi - Wch + Wcl) / Pi;
        end
        else
        begin
          h_i[i] := (-(Sin(Wch * i) / (i * Pi))) + (Sin(Wcl * i) / (i * Pi));
        end;
        h_windowed := 0.54 + 0.46 * Cos((i * Pi) / M);
        h_i[i] := h_i[i] * h_windowed;
      end;
      SetLength(bsf_fir, 0);
      target_array := bsf_fir;
    end;
  else
    Exit;
  end;

  if (RadioGroup2.ItemIndex > 0) and (RadioGroup2.ItemIndex < 3) and (orde > 0) then
  begin
    h_sum := 0;
    for i := -M to M do
    begin
      h_sum := h_sum + h_i[i];
    end;

    h_mean := h_sum / orde;

    for i := -M to M do
    begin
      h_i[i] := h_i[i] - h_mean;
    end;
  end;

  for i := 0 to sampleCount - 1 do
  begin
    forward_filtering[i] := 0;
    for j := 0 to orde - 1 do
    begin
      if (i - j >= 0) then
      begin
        forward_filtering[i] := forward_filtering[i] + ecg_data[i - j] * h_i[j - M];
      end;
    end;
  end;

  SetLength(target_array, sampleCount);
  for i := 0 to sampleCount - 1 do
  begin
    backward_filtering[i] := 0;
    for j := 0 to orde - 1 do
    begin
      if (i + j < sampleCount) then
      begin
        backward_filtering[i] := backward_filtering[i] + forward_filtering[i + j] * h_i[j - M];
      end;
    end;
    target_array[i] := backward_filtering[i];
  end;

  Series6.Clear;
  for i := 0 to sampleCount - 1 do
  begin
    Series6.AddXY(i / fs, target_array[i]);
  end;
end;

procedure TForm2.Button9Click(Sender: TObject);
var
  i, r_peak_index, sampleCount: Integer;
  beat_start_index, beat_end_index: Integer;
  r_local_index: Integer;
  max_val: Extended;
  window_before, window_after: Integer;
  search_start, search_end: Integer;
  source_data: TArray<Extended>;
  main_beat_start_time: Extended;
  plot_time: Extended;
  P_START_S, P_END_S: Extended;
  QRS_START_S, QRS_END_S: Extended;
  T_START_S, T_END_S: Extended;
begin
  fs := 360;

  SetLength(source_data, 0);
  source_data := raw_data;

  sampleCount := Length(source_data);
  r_peak_index := -1;
  max_val := -Infinity;
  search_start := sampleCount div 4;
  search_end := sampleCount * 3 div 4;
  for i := search_start to search_end do
  begin
    if source_data[i] > max_val then
    begin
      max_val := source_data[i];
      r_peak_index := i;
    end;
  end;

  window_before := Round(0.4 * fs);
  window_after := Round(0.6 * fs);
  beat_start_index := r_peak_index - window_before;
  beat_end_index := r_peak_index + window_after;
  if beat_start_index < 0 then
  begin
    beat_start_index := 0;
  end;
  if beat_end_index >= sampleCount then
  begin
    beat_end_index := sampleCount - 1;
  end;

  SetLength(one_beat_view_data, beat_end_index - beat_start_index + 1);
  for i := 0 to Length(one_beat_view_data) - 1 do
  begin
    one_beat_view_data[i] := source_data[beat_start_index + i];
  end;

  r_local_index := r_peak_index - beat_start_index;

  P_START_S := (r_local_index / fs) - 0.4;
  P_END_S   := (r_local_index / fs) - 0.07;
  QRS_START_S := (r_local_index / fs) - 0.08;
  QRS_END_S   := (r_local_index / fs) + 0.05;
  T_START_S := (r_local_index / fs) + 0.1;
  T_END_S   := (r_local_index / fs) + 0.70;

  ZeroPadded(one_beat_view_data, P_START_S, P_END_S, p_wave_signal);
  ZeroPadded(one_beat_view_data, QRS_START_S, QRS_END_S, qrs_complex_signal);
  ZeroPadded(one_beat_view_data, T_START_S, T_END_S, t_wave_signal);

  Series10.Clear;
  Series11.Clear;
  Series12.Clear;
  Series13.Clear;

  main_beat_start_time := beat_start_index / fs;
  for i := 0 to Length(one_beat_view_data) - 1 do
  begin
    plot_time := main_beat_start_time + (i / fs);

    Series10.AddXY(plot_time, one_beat_view_data[i]);
    Series11.AddXY(plot_time, p_wave_signal[i]);
    Series12.AddXY(plot_time, qrs_complex_signal[i]);
    Series13.AddXY(plot_time, t_wave_signal[i]);
  end;
end;

procedure TForm2.ZeroPadded(const source_beat: TArray<Extended>;
  startTime_s, endTime_s: Extended; out padded_segment: TArray<Extended>);
var
  j, seg_start_idx, seg_end_idx: Integer;
begin
  SetLength(padded_segment, Length(source_beat));
  for j := 0 to Length(padded_segment) - 1 do
  begin
    padded_segment[j] := 0;
  end;

  seg_start_idx := Round(startTime_s * fs);
  seg_end_idx   := Round(endTime_s * fs);

  if seg_start_idx < 0 then
  begin
    seg_start_idx := 0;
  end;
  if seg_end_idx >= Length(source_beat) then
  begin
    seg_end_idx := Length(source_beat) - 1;
  end;

  if seg_start_idx < seg_end_idx then
  begin
    for j := seg_start_idx to seg_end_idx do
    begin
      padded_segment[j] := source_beat[j];
    end;
  end;
end;

procedure TForm2.RadioGroup1Click(Sender: TObject);
begin
  UpdateUIControls;
  UpdateFilterAndPlots;
end;

procedure TForm2.RadioGroup2Click(Sender: TObject);
begin
  case RadioGroup2.ItemIndex of
    0:
    begin
      Edit2.Enabled := True;
      Edit3.Enabled := False;
    end;
    1:
    begin
      Edit2.Enabled := False;
      Edit3.Enabled := True;
    end;
    2, 3:
    begin
      Edit2.Enabled := True;
      Edit3.Enabled := True;
    end;
  end;
end;

procedure TForm2.UpdateUIControls;
begin
  if RadioGroup1.ItemIndex in [0, 1] then
  begin
    ScrollBar2.Enabled := False;
    Label3.Enabled := False;
    Label5.Enabled := False;
  end
  else
  begin
    ScrollBar2.Enabled := True;
    Label3.Enabled := True;
    Label5.Enabled := True;
  end;
end;

procedure TForm2.UpdateFilterAndPlots;
var
  r, teta: Extended;
begin
  r := ScrollBar1.Position / 1000;

  if RadioGroup1.ItemIndex in [0, 1] then
  begin
    teta := 0;
    Label4.Caption := 'r = ' + FloatToStrF(r, ffFixed, 3, 3);
    Label5.Caption := 'θ is not applicable';
  end
  else
  begin
    teta := ScrollBar2.Position * (pi / 180);
    Label4.Caption := 'r = ' + FloatToStrF(r, ffFixed, 3, 3);
    Label5.Caption := 'θ = ' + IntToStr(ScrollBar2.Position) + '°';
  end;

  Lingkaran;
  Pole(r, teta);
  Zero;
  SinyalOutput(r, teta);
end;

procedure TForm2.Lingkaran;
var
  t: Integer;
  x, y: Extended;
begin
  Series2.Clear;
  Series3.Clear;
  for t := -1000 to 1000 do
  begin
    x := t / 1000;
    y := Sqrt(1 - Power(x, 2));
    Series9.AddXY(x, y);
  end;
  for t := 1000 downto -1000 do
  begin
    x := t / 1000;
    y := -Sqrt(1 - Power(x, 2));
    Series17.AddXY(x, y);
  end;
end;

procedure TForm2.Pole(AR, ATeta: Extended);
var
  p, xp1, yp1, xp11, yp11: Extended;
begin
  Series18.Clear;
  Series19.Clear;
  Series22.Clear;
  Series23.Clear;

  if RadioGroup1.ItemIndex in [0, 1] then
  begin
    Series18.AddXY(AR, 0);
  end
  else
  begin
    xp1 := AR * cos(ATeta);
    yp1 := AR * sin(ATeta);
    xp11 := AR * cos(-ATeta);
    yp11 := AR * sin(-ATeta);

    Series18.AddXY(xp1, yp1);
    Series19.AddXY(xp11, yp11);
  end;

  p := -1.2;
  while p <= 1.2 do
  begin
    Series22.AddXY(p, 0);
    Series23.AddXY(0, p);
    p := p + 0.01;
  end;
end;

procedure TForm2.Zero;
var
  z_teta: Extended;
begin
  Series20.Clear;
  Series21.Clear;

  if RadioGroup1.ItemIndex = 0 then
  begin
    Series20.AddXY(-1, 0);
  end
  else if RadioGroup1.ItemIndex = 1 then
  begin
    Series20.AddXY(1, 0);
  end
  else if RadioGroup1.ItemIndex = 2 then
  begin
    Series20.AddXY(1, 0);
    Series21.AddXY(-1, 0);
  end
  else if RadioGroup1.ItemIndex = 3 then
  begin
    z_teta := (ScrollBar2.Position)*(pi/180);
    Series20.AddXY(cos(z_teta), sin(z_teta));
    Series21.AddXY(cos(z_teta), -sin(z_teta));
  end;
end;

procedure TForm2.ScrollBar1Change(Sender: TObject);
begin
  UpdateFilterAndPlots;
end;

procedure TForm2.ScrollBar2Change(Sender: TObject);
begin
  UpdateFilterAndPlots;
end;

procedure TForm2.SinyalOutput(AR, ATeta: Extended);
var
  t: Integer;
  G: Extended;
begin
  Series10.Clear;

  FillChar(y1, SizeOf(y1), 0);
  FillChar(y2, SizeOf(y2), 0);
  FillChar(y3, SizeOf(y3), 0);
  FillChar(y4, SizeOf(y4), 0);

  if RadioGroup1.ItemIndex = 0 then
  begin
    G := (1 - AR) / 2;
    b0 := G;
    b1 := G;
    b2 := 0;
    a1 := -AR;
    a2 := 0;

    y1[0] := G * ecg_data[0];
    for t := 1 to length(ecg_data) - 1 do
    begin
      y1[t] := AR * y1[t-1] + G * (ecg_data[t] + ecg_data[t-1]);
    end;
    for t := 0 to length(ecg_data) - 1 do
    begin
      Series3.AddXY(time_data[t], y1[t]);
    end;

    ListBox1.Clear;
    ListBox1.Items.Add('IIR Filter Coefficients');
    ListBox1.Items.Add('-----------------------');
    ListBox1.Items.Add(Format('b0: %f', [b0]));
    ListBox1.Items.Add(Format('b1: %f', [b1]));
    ListBox1.Items.Add(Format('b2: %f', [b2]));
    ListBox1.Items.Add(Format('a1: %f', [a1]));
    ListBox1.Items.Add(Format('a2: %f', [a2]));
  end
  else if RadioGroup1.ItemIndex = 1 then
  begin
    G := (1 + AR) / 2;

    b0 := G;
    b1 := -G;
    b2 := 0;
    a1 := -AR;
    a2 := 0;

    y2[0] := G * ecg_data[0];
    for t := 1 to length(ecg_data) - 1 do
    begin
      y2[t] := AR * y2[t-1] + G * (ecg_data[t] - ecg_data[t-1]);
    end;
    for t := 0 to length(ecg_data) - 1 do
    begin
      Series3.AddXY(time_data[t], y2[t]);
    end;

    ListBox1.Clear;
    ListBox1.Items.Add('IIR Filter Coefficients');
    ListBox1.Items.Add('-----------------------');
    ListBox1.Items.Add(Format('b0: %f', [b0]));
    ListBox1.Items.Add(Format('b1: %f', [b1]));
    ListBox1.Items.Add(Format('b2: %f', [b2]));
    ListBox1.Items.Add(Format('a1: %f', [a1]));
    ListBox1.Items.Add(Format('a2: %f', [a2]));
  end
  else if RadioGroup1.ItemIndex = 2 then
  begin
    G := (1 - sqr(AR));

    b0 := G;
    b1 := 0;
    b2 := -G;
    a1 := -2 * AR * cos(ATeta);
    a2 := sqr(AR);

    y3[0] := G * ecg_data[0];
    y3[1] := G * (ecg_data[1]) + (2*AR*cos(ATeta)*y3[0]);
    for t := 2 to length(ecg_data) - 1 do
    begin
      y3[t] := G * (ecg_data[t] - ecg_data[t-2]) + (2 * AR * cos(ATeta) * y3[t-1]) - (sqr(AR) * y3[t-2]);
    end;
    for t := 0 to length(ecg_data) - 1 do
    begin
      Series3.AddXY(time_data[t], y3[t]);
    end;

    ListBox1.Clear;
    ListBox1.Items.Add('IIR Filter Coefficients');
    ListBox1.Items.Add('-----------------------');
    ListBox1.Items.Add(Format('b0: %f', [b0]));
    ListBox1.Items.Add(Format('b1: %f', [b1]));
    ListBox1.Items.Add(Format('b2: %f', [b2]));
    ListBox1.Items.Add(Format('a1: %f', [a1]));
    ListBox1.Items.Add(Format('a2: %f', [a2]));
  end
  else if RadioGroup1.ItemIndex = 3 then
  begin
    if (2 - 2*cos(ATeta)) <> 0 then
    begin
      G := (1 - 2*AR*cos(ATeta) + sqr(AR)) / (2 - 2*cos(ATeta));
    end
    else
    begin
      G := 1;
    end;

    b0 := G;
    b1 := -G * 2 * cos(ATeta);
    b2 := G;
    a1 := -2 * AR * cos(ATeta);
    a2 := sqr(AR);


    y4[0] := G * ecg_data[0];
    y4[1] := G * (ecg_data[1] - (2*cos(ATeta)*ecg_data[0])) + (2*AR*cos(ATeta)*y4[0]);
    for t := 2 to length(ecg_data) - 1 do
    begin
      y4[t] := G * (ecg_data[t] - (2*cos(ATeta)*ecg_data[t-1]) + ecg_data[t-2]) + (2*AR*cos(ATeta)*y4[t-1]) - (sqr(AR)*y4[t-2]);
    end;
    for t := 0 to length(ecg_data) - 1 do
    begin
      Series3.AddXY(time_data[t], y4[t]);
    end;

    ListBox1.Clear;
    ListBox1.Items.Add('IIR Filter Coefficients');
    ListBox1.Items.Add('-----------------------');
    ListBox1.Items.Add(Format('b0: %f', [b0]));
    ListBox1.Items.Add(Format('b1: %f', [b1]));
    ListBox1.Items.Add(Format('b2: %f', [b2]));
    ListBox1.Items.Add(Format('a1: %f', [a1]));
    ListBox1.Items.Add(Format('a2: %f', [a2]));
  end;
end;

end.
