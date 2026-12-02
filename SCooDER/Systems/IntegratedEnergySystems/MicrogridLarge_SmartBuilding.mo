within SCooDER.Systems.IntegratedEnergySystems;
model MicrogridLarge_SmartBuilding
  parameter Integer n_batt = 1;
  MicrogridLarge.MicrogridLarge_multiBatt Microgrid(
    n_batt=n_batt,
    PV_modules=28,                                  term_p(redeclare package
        PhaseSystem = PhaseSystem))
    annotation (Placement(transformation(extent={{0,20},{40,60}})));
  SmartBuilding.smartBuilding_HVAC Building
    annotation (Placement(transformation(extent={{-40,-40},{0,0}})));
  Buildings.BoundaryConditions.WeatherData.ReaderTMY3 weaDat(filNam=
        ModelicaServices.ExternalReferences.loadResource("modelica://SCooDER/Systems/SmartBuilding/El_Cajon-Gillespie_Field_AP.mos"),
      computeWetBulbTemperature=true) "Weather data reader"
    annotation (Placement(transformation(extent={{-80,-30},{-60,-10}})));
  Modelica.Blocks.Sources.Constant zero(k=0)
    annotation (Placement(transformation(extent={{70,0},{50,20}})));
  Modelica.Blocks.Interfaces.RealInput gridConnected
    annotation (Placement(transformation(extent={{-140,60},{-100,100}})));
  Modelica.Blocks.Interfaces.RealInput PBattCtrl[n_batt]
    annotation (Placement(transformation(extent={{-140,30},{-100,70}})));
  Buildings.Electrical.AC.OnePhase.Sources.Grid grid(
    f=60,
    V=240,
    terminal(redeclare package PhaseSystem = PhaseSystem))
    annotation (Placement(transformation(extent={{10,70},{30,90}})));
  replaceable package PhaseSystem = Buildings.Electrical.PhaseSystems.OnePhase;
equation
  connect(Building.PBui, Microgrid.P_Load_high)
    annotation (Line(points={{2,-20},{22,-20},{22,18}},
                                                      color={0,0,127}));
  connect(weaDat.weaBus, Building.weaBus) annotation (Line(
      points={{-60,-20},{-40,-20}},
      color={255,204,51},
      thickness=0.5));
  connect(Microgrid.weaBus, weaDat.weaBus) annotation (Line(
      points={{0,30},{-50,30},{-50,-20},{-60,-20}},
      color={255,204,51},
      thickness=0.5));
  connect(zero.y, Microgrid.Q_Load_low)
    annotation (Line(points={{49,10},{38,10},{38,18}}, color={0,0,127}));
  connect(Microgrid.P_Load_low, zero.y)
    annotation (Line(points={{34,18},{34,10},{49,10}}, color={0,0,127}));
  connect(Microgrid.Q_Load_high, zero.y)
    annotation (Line(points={{26,18},{26,10},{49,10}}, color={0,0,127}));
  connect(gridConnected, Microgrid.gridConnected) annotation (Line(points={{-120,80},
          {-12,80},{-12,56},{-4,56}},     color={0,0,127}));
  connect(PBattCtrl, Microgrid.PBattCtrl)
    annotation (Line(points={{-120,50},{-4,50}}, color={0,0,127}));
  connect(Microgrid.PGenCtrl, zero.y)
    annotation (Line(points={{-4,44},{-12,44},{-12,10},{49,10}},
                                                             color={0,0,127}));
  connect(grid.terminal, Microgrid.term_p)
    annotation (Line(points={{20,70},{20,60}}, color={0,120,120}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end MicrogridLarge_SmartBuilding;
