<?xml version='1.0' encoding='UTF-8'?>
<esdl:EnergySystem xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:esdl="http://www.tno.nl/esdl" name="Untitled EnergySystem with return network_test__simulator__happy_path" id="a001d321-658c-4e93-b66f-f9a34e537e1e" description="" esdlVersion="v2207" version="1">
  <energySystemInformation xsi:type="esdl:EnergySystemInformation" id="c615f17e-c077-48c4-8a78-6ae05f8a908f">
    <carriers xsi:type="esdl:Carriers" id="c27258b1-f4f6-4e09-a77a-ce466dbd82d2">
      <carrier xsi:type="esdl:HeatCommodity" id="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a" name="HeatSupply" supplyTemperature="80.0"/>
      <carrier xsi:type="esdl:HeatCommodity" id="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret" returnTemperature="40.0" name="HeatReturn"/>
    </carriers>
    <quantityAndUnits xsi:type="esdl:QuantityAndUnits" id="f61a1799-bf04-416a-b15e-93097722ada7">
      <quantityAndUnit xsi:type="esdl:QuantityAndUnitType" id="e9405fc8-5e57-4df5-8584-4babee7cdf1b" description="Power in MW" physicalQuantity="POWER" multiplier="MEGA" unit="WATT"/>
      <quantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="FLOW" multiplier="KILO" unit="GRAM" perTimeUnit="SECOND" id="60e7f7a6-0b86-4ac2-b111-b792abee532e"/>
      <quantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="PRESSURE" unit="PASCAL" id="ac67c080-fd36-4905-9059-44760b61af20"/>
      <quantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="TEMPERATURE" unit="KELVIN" id="7802259d-8c33-4955-bcb8-be788276f956"/>
      <quantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="FLOW" unit="CUBIC_METRE" perTimeUnit="SECOND" id="095f1c41-db2a-4b50-963d-f0e824671c28"/>
      <quantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="POWER" unit="WATT" id="50d7ec86-bf09-480e-aad9-ab7581717ad2"/>
      <quantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="SPEED" unit="METRE" perTimeUnit="SECOND" id="689cda98-397f-4262-abd3-ba66673171d4"/>
    </quantityAndUnits>
    <dataSources xsi:type="esdl:DataSources" id="d3195ed7-1cb7-466f-9e93-27b6ed3dda56"/>
    <dataconfigurations xsi:type="esdl:DataConfigurations" id="883d5cd2-abde-4b43-ba08-9cbed3f93ac3">
      <configurations xsi:type="esdl:DatabaseConfiguration" id="43e0562f-affc-4b5f-ad71-1e3e45c9401d" database="omotes_timeseries" type="POSTGRESQL" host="omotes_postgres" port="6432"/>
    </dataconfigurations>
  </energySystemInformation>
  <instance xsi:type="esdl:Instance" id="a357cbbe-f277-42b1-8456-cbbadc8ceb2e" name="Untitled Instance">
    <area xsi:type="esdl:Area" id="e4002c22-abd5-43f6-81a8-e6b5f960bfa5" name="Untitled Area">
      <asset xsi:type="esdl:HeatingDemand" name="HeatingDemand_48f3" id="48f3e425-2143-4dcd-9101-c7e22559e82b">
        <geometry xsi:type="esdl:Point" lon="4.63726043701172" lat="52.158769628869045" CRS="WGS84"/>
        <port xsi:type="esdl:InPort" id="af0904f7-ba1f-4e79-9040-71e08041601b" name="In" connectedTo="3f2dc09a-0cee-44bd-a337-cea55461a334" carrier="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a">
          <profile xsi:type="esdl:DataTableProfile" id="33ee072c-516e-4b64-8401-1a89d697ce58" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a" columnName="mass_flow" filter="&quot;assetId&quot;='48f3e425-2143-4dcd-9101-c7e22559e82b' AND &quot;portId&quot;='af0904f7-ba1f-4e79-9040-71e08041601b'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="60e7f7a6-0b86-4ac2-b111-b792abee532e"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="02746346-2459-48f2-adba-acd21b0620ff" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a" columnName="pressure" filter="&quot;assetId&quot;='48f3e425-2143-4dcd-9101-c7e22559e82b' AND &quot;portId&quot;='af0904f7-ba1f-4e79-9040-71e08041601b'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="ac67c080-fd36-4905-9059-44760b61af20"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="d3302fc9-aa98-47eb-badc-893849c9a8bf" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a" columnName="temperature" filter="&quot;assetId&quot;='48f3e425-2143-4dcd-9101-c7e22559e82b' AND &quot;portId&quot;='af0904f7-ba1f-4e79-9040-71e08041601b'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="7802259d-8c33-4955-bcb8-be788276f956"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="e0bf6605-63d7-421a-91e2-7d43ebabf548" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a" columnName="volume_flow" filter="&quot;assetId&quot;='48f3e425-2143-4dcd-9101-c7e22559e82b' AND &quot;portId&quot;='af0904f7-ba1f-4e79-9040-71e08041601b'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="095f1c41-db2a-4b50-963d-f0e824671c28"/>
          </profile>
        </port>
        <port xsi:type="esdl:OutPort" id="e890f65f-80e7-46fa-8c52-5385324bf686" name="Out" connectedTo="422cb921-23d2-4410-9072-aaa5796a0620" carrier="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret">
          <profile xsi:type="esdl:InfluxDBProfile" startDate="2019-01-01T00:00:00.000000+0000" filters="" id="62d7e2a4-9919-4fa2-90f4-29e8f188919f" measurement="WarmingUp default profiles" database="energy_profiles" host="profiles.warmingup.info" port="443" field="demand1_MW" endDate="2019-12-31T22:00:00.000000+0000">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="e9405fc8-5e57-4df5-8584-4babee7cdf1b"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="27a4b89e-ecaa-4c4f-8652-f065ac5dcff3" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret" columnName="mass_flow" filter="&quot;assetId&quot;='48f3e425-2143-4dcd-9101-c7e22559e82b' AND &quot;portId&quot;='e890f65f-80e7-46fa-8c52-5385324bf686'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="60e7f7a6-0b86-4ac2-b111-b792abee532e"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="412ffaec-13ae-420c-84ca-29bd6692f1b9" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret" columnName="pressure" filter="&quot;assetId&quot;='48f3e425-2143-4dcd-9101-c7e22559e82b' AND &quot;portId&quot;='e890f65f-80e7-46fa-8c52-5385324bf686'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="ac67c080-fd36-4905-9059-44760b61af20"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="51e7d0b8-9a14-492e-bb82-8e44c8378b3d" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret" columnName="temperature" filter="&quot;assetId&quot;='48f3e425-2143-4dcd-9101-c7e22559e82b' AND &quot;portId&quot;='e890f65f-80e7-46fa-8c52-5385324bf686'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="7802259d-8c33-4955-bcb8-be788276f956"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="fb5a6270-6046-4c92-a35f-2ae868338a94" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret" columnName="volume_flow" filter="&quot;assetId&quot;='48f3e425-2143-4dcd-9101-c7e22559e82b' AND &quot;portId&quot;='e890f65f-80e7-46fa-8c52-5385324bf686'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="095f1c41-db2a-4b50-963d-f0e824671c28"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="2390cd66-e570-4d43-ab06-6627e11811de" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret" columnName="heat_demand_set_point" filter="&quot;assetId&quot;='48f3e425-2143-4dcd-9101-c7e22559e82b' AND &quot;portId&quot;='e890f65f-80e7-46fa-8c52-5385324bf686'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="50d7ec86-bf09-480e-aad9-ab7581717ad2"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="934b5853-77ef-4de0-bd56-38e2cc34568a" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret" columnName="heat_demand" filter="&quot;assetId&quot;='48f3e425-2143-4dcd-9101-c7e22559e82b' AND &quot;portId&quot;='e890f65f-80e7-46fa-8c52-5385324bf686'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="50d7ec86-bf09-480e-aad9-ab7581717ad2"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:GenericProducer" power="5000000.0" name="GenericProducer_cf3d" id="cf3d4b5e-437f-4c1b-a7f9-7fd7e8a269b4">
        <geometry xsi:type="esdl:Point" lon="4.558639526367188" lat="52.148869383489114" CRS="WGS84"/>
        <port xsi:type="esdl:OutPort" id="2d818e3d-8a39-4cec-afa0-f6dbbfd50696" name="Out" connectedTo="a9793a5e-df4f-4795-8079-015dfaf57f82" carrier="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a">
          <profile xsi:type="esdl:DataTableProfile" id="c0e7eadc-a13b-4695-b90a-0f5e60ded2f0" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a" columnName="mass_flow" filter="&quot;assetId&quot;='cf3d4b5e-437f-4c1b-a7f9-7fd7e8a269b4' AND &quot;portId&quot;='2d818e3d-8a39-4cec-afa0-f6dbbfd50696'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="60e7f7a6-0b86-4ac2-b111-b792abee532e"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="4fdd4ff7-e95b-4511-a8b0-278c1ea26449" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a" columnName="pressure" filter="&quot;assetId&quot;='cf3d4b5e-437f-4c1b-a7f9-7fd7e8a269b4' AND &quot;portId&quot;='2d818e3d-8a39-4cec-afa0-f6dbbfd50696'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="ac67c080-fd36-4905-9059-44760b61af20"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="c5dfe3da-8aff-48de-a352-8b226d7f2fe8" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a" columnName="temperature" filter="&quot;assetId&quot;='cf3d4b5e-437f-4c1b-a7f9-7fd7e8a269b4' AND &quot;portId&quot;='2d818e3d-8a39-4cec-afa0-f6dbbfd50696'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="7802259d-8c33-4955-bcb8-be788276f956"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="9c80e946-6929-44e3-ac7d-aca49bcad0c3" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a" columnName="volume_flow" filter="&quot;assetId&quot;='cf3d4b5e-437f-4c1b-a7f9-7fd7e8a269b4' AND &quot;portId&quot;='2d818e3d-8a39-4cec-afa0-f6dbbfd50696'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="095f1c41-db2a-4b50-963d-f0e824671c28"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="9ae00b6e-4373-4c78-8d9d-b7e05001c149" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a" columnName="heat_supply_set_point" filter="&quot;assetId&quot;='cf3d4b5e-437f-4c1b-a7f9-7fd7e8a269b4' AND &quot;portId&quot;='2d818e3d-8a39-4cec-afa0-f6dbbfd50696'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="50d7ec86-bf09-480e-aad9-ab7581717ad2"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="617ee42c-55db-4587-9a02-b02e3191e6d6" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a" columnName="heat_supplied" filter="&quot;assetId&quot;='cf3d4b5e-437f-4c1b-a7f9-7fd7e8a269b4' AND &quot;portId&quot;='2d818e3d-8a39-4cec-afa0-f6dbbfd50696'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="50d7ec86-bf09-480e-aad9-ab7581717ad2"/>
          </profile>
        </port>
        <port xsi:type="esdl:InPort" id="9c258b9d-3149-4720-8931-f4bef1080ec1" name="In" connectedTo="935fb733-9f76-4a8d-8899-1ad8689a4b12" carrier="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret">
          <profile xsi:type="esdl:DataTableProfile" id="e4aa417e-44a0-4d85-867b-c5608f14b699" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret" columnName="mass_flow" filter="&quot;assetId&quot;='cf3d4b5e-437f-4c1b-a7f9-7fd7e8a269b4' AND &quot;portId&quot;='9c258b9d-3149-4720-8931-f4bef1080ec1'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="60e7f7a6-0b86-4ac2-b111-b792abee532e"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="603aadb1-540d-4a30-b756-d9777595dba5" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret" columnName="pressure" filter="&quot;assetId&quot;='cf3d4b5e-437f-4c1b-a7f9-7fd7e8a269b4' AND &quot;portId&quot;='9c258b9d-3149-4720-8931-f4bef1080ec1'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="ac67c080-fd36-4905-9059-44760b61af20"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="ad5a2bac-0b6e-4e13-9cf6-eb62eaa6d810" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret" columnName="temperature" filter="&quot;assetId&quot;='cf3d4b5e-437f-4c1b-a7f9-7fd7e8a269b4' AND &quot;portId&quot;='9c258b9d-3149-4720-8931-f4bef1080ec1'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="7802259d-8c33-4955-bcb8-be788276f956"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="a8907744-2e1d-4566-9b2f-e0ac3c1a8f92" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret" columnName="volume_flow" filter="&quot;assetId&quot;='cf3d4b5e-437f-4c1b-a7f9-7fd7e8a269b4' AND &quot;portId&quot;='9c258b9d-3149-4720-8931-f4bef1080ec1'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="095f1c41-db2a-4b50-963d-f0e824671c28"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" name="Pipe1" length="6267.0" id="Pipe1" innerDiameter="0.5" related="Pipe1_ret">
        <geometry xsi:type="esdl:Line" CRS="WGS84">
          <point xsi:type="esdl:Point" lon="4.558639526367188" lat="52.148869383489114"/>
          <point xsi:type="esdl:Point" lon="4.594688415527345" lat="52.16740421514521"/>
          <point xsi:type="esdl:Point" lon="4.63726043701172" lat="52.158769628869045"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="a9793a5e-df4f-4795-8079-015dfaf57f82" name="In" connectedTo="2d818e3d-8a39-4cec-afa0-f6dbbfd50696" carrier="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a">
          <profile xsi:type="esdl:DataTableProfile" id="6eec7412-d345-4e36-bcd1-e6d1bfd5f10a" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a" columnName="mass_flow" filter="&quot;assetId&quot;='Pipe1' AND &quot;portId&quot;='a9793a5e-df4f-4795-8079-015dfaf57f82'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="60e7f7a6-0b86-4ac2-b111-b792abee532e"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="b22c57de-9fab-47fe-96d6-5b0f4d44719e" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a" columnName="pressure" filter="&quot;assetId&quot;='Pipe1' AND &quot;portId&quot;='a9793a5e-df4f-4795-8079-015dfaf57f82'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="ac67c080-fd36-4905-9059-44760b61af20"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="e602e308-4a64-43c1-9180-723547eda947" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a" columnName="temperature" filter="&quot;assetId&quot;='Pipe1' AND &quot;portId&quot;='a9793a5e-df4f-4795-8079-015dfaf57f82'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="7802259d-8c33-4955-bcb8-be788276f956"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="b0b81c8c-dc0d-4dc7-bda2-de41b750810f" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a" columnName="volume_flow" filter="&quot;assetId&quot;='Pipe1' AND &quot;portId&quot;='a9793a5e-df4f-4795-8079-015dfaf57f82'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="095f1c41-db2a-4b50-963d-f0e824671c28"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="e55a68af-0287-45b8-8c61-b16e73c8c7e3" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a" columnName="velocity" filter="&quot;assetId&quot;='Pipe1' AND &quot;portId&quot;='a9793a5e-df4f-4795-8079-015dfaf57f82'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="689cda98-397f-4262-abd3-ba66673171d4"/>
          </profile>
        </port>
        <port xsi:type="esdl:OutPort" id="3f2dc09a-0cee-44bd-a337-cea55461a334" name="Out" connectedTo="af0904f7-ba1f-4e79-9040-71e08041601b" carrier="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a">
          <profile xsi:type="esdl:DataTableProfile" id="0f29cf19-6c0c-4029-bd25-eff33ffdcf8f" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a" columnName="mass_flow" filter="&quot;assetId&quot;='Pipe1' AND &quot;portId&quot;='3f2dc09a-0cee-44bd-a337-cea55461a334'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="60e7f7a6-0b86-4ac2-b111-b792abee532e"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="b8905b26-c287-4d93-9f7c-6f844d80952c" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a" columnName="pressure" filter="&quot;assetId&quot;='Pipe1' AND &quot;portId&quot;='3f2dc09a-0cee-44bd-a337-cea55461a334'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="ac67c080-fd36-4905-9059-44760b61af20"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="d4faa27a-1a39-4e41-8726-4c0033553e1b" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a" columnName="temperature" filter="&quot;assetId&quot;='Pipe1' AND &quot;portId&quot;='3f2dc09a-0cee-44bd-a337-cea55461a334'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="7802259d-8c33-4955-bcb8-be788276f956"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="c7a87968-0f92-4ad3-a3ba-7aacfa55f428" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a" columnName="volume_flow" filter="&quot;assetId&quot;='Pipe1' AND &quot;portId&quot;='3f2dc09a-0cee-44bd-a337-cea55461a334'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="095f1c41-db2a-4b50-963d-f0e824671c28"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="cff3c56a-2398-4ee2-ae80-a8e9acd0a694" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a" columnName="velocity" filter="&quot;assetId&quot;='Pipe1' AND &quot;portId&quot;='3f2dc09a-0cee-44bd-a337-cea55461a334'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="689cda98-397f-4262-abd3-ba66673171d4"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="a3bc1cea-7ab9-43c3-ac6f-d415e952396b" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a" columnName="pressure_loss" filter="&quot;assetId&quot;='Pipe1' AND &quot;portId&quot;='3f2dc09a-0cee-44bd-a337-cea55461a334'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="ac67c080-fd36-4905-9059-44760b61af20"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="8449aa9c-9810-4ff2-99da-71d882aa7fd1" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a" columnName="pressure_loss_per_length" filter="&quot;assetId&quot;='Pipe1' AND &quot;portId&quot;='3f2dc09a-0cee-44bd-a337-cea55461a334'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="ac67c080-fd36-4905-9059-44760b61af20"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="31b1d265-34ba-43f5-885f-db10b2e1dcae" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a" columnName="heat_loss" filter="&quot;assetId&quot;='Pipe1' AND &quot;portId&quot;='3f2dc09a-0cee-44bd-a337-cea55461a334'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="50d7ec86-bf09-480e-aad9-ab7581717ad2"/>
          </profile>
        </port>
      </asset>
      <asset xsi:type="esdl:Pipe" name="Pipe1_ret" id="Pipe1_ret" length="6267.0" innerDiameter="0.5" related="Pipe1">
        <geometry xsi:type="esdl:Line">
          <point xsi:type="esdl:Point" lon="4.636858896813017" lat="52.15885962895904" CRS="WGS84"/>
          <point xsi:type="esdl:Point" lon="4.5942969754153795" lat="52.16749421523521" CRS="WGS84"/>
          <point xsi:type="esdl:Point" lon="4.558225705568235" lat="52.14895938357911" CRS="WGS84"/>
        </geometry>
        <port xsi:type="esdl:InPort" id="422cb921-23d2-4410-9072-aaa5796a0620" name="In_ret" connectedTo="e890f65f-80e7-46fa-8c52-5385324bf686" carrier="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret">
          <profile xsi:type="esdl:DataTableProfile" id="b014f7e9-f2a6-43d6-8e77-b6faf1d1192e" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret" columnName="mass_flow" filter="&quot;assetId&quot;='Pipe1_ret' AND &quot;portId&quot;='422cb921-23d2-4410-9072-aaa5796a0620'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="60e7f7a6-0b86-4ac2-b111-b792abee532e"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="d9fa4cec-a5d6-4582-9a9d-895da77554b7" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret" columnName="pressure" filter="&quot;assetId&quot;='Pipe1_ret' AND &quot;portId&quot;='422cb921-23d2-4410-9072-aaa5796a0620'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="ac67c080-fd36-4905-9059-44760b61af20"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="fee7a8aa-c339-487f-9cc0-83991b547479" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret" columnName="temperature" filter="&quot;assetId&quot;='Pipe1_ret' AND &quot;portId&quot;='422cb921-23d2-4410-9072-aaa5796a0620'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="7802259d-8c33-4955-bcb8-be788276f956"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="e19a46c7-a3ad-4c91-aea8-c2ed4d3fa8fe" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret" columnName="volume_flow" filter="&quot;assetId&quot;='Pipe1_ret' AND &quot;portId&quot;='422cb921-23d2-4410-9072-aaa5796a0620'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="095f1c41-db2a-4b50-963d-f0e824671c28"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="146e0a15-3203-49c9-94c8-7b2040f39645" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret" columnName="velocity" filter="&quot;assetId&quot;='Pipe1_ret' AND &quot;portId&quot;='422cb921-23d2-4410-9072-aaa5796a0620'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="689cda98-397f-4262-abd3-ba66673171d4"/>
          </profile>
        </port>
        <port xsi:type="esdl:OutPort" id="935fb733-9f76-4a8d-8899-1ad8689a4b12" name="Out_ret" connectedTo="9c258b9d-3149-4720-8931-f4bef1080ec1" carrier="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret">
          <profile xsi:type="esdl:DataTableProfile" id="7a05ce6c-3d85-49d4-9ae8-abfa7a1a8eb9" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret" columnName="mass_flow" filter="&quot;assetId&quot;='Pipe1_ret' AND &quot;portId&quot;='935fb733-9f76-4a8d-8899-1ad8689a4b12'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="60e7f7a6-0b86-4ac2-b111-b792abee532e"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="d1b7af64-d804-42a3-b659-57300f5176d0" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret" columnName="pressure" filter="&quot;assetId&quot;='Pipe1_ret' AND &quot;portId&quot;='935fb733-9f76-4a8d-8899-1ad8689a4b12'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="ac67c080-fd36-4905-9059-44760b61af20"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="f6dbd707-fad5-4283-87f2-25ce47a17e44" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret" columnName="temperature" filter="&quot;assetId&quot;='Pipe1_ret' AND &quot;portId&quot;='935fb733-9f76-4a8d-8899-1ad8689a4b12'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="7802259d-8c33-4955-bcb8-be788276f956"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="c1a08e92-29e2-4a2e-9f0b-950cc8b7f750" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret" columnName="volume_flow" filter="&quot;assetId&quot;='Pipe1_ret' AND &quot;portId&quot;='935fb733-9f76-4a8d-8899-1ad8689a4b12'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="095f1c41-db2a-4b50-963d-f0e824671c28"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="7db457f0-6d1e-407c-ae9f-f66a2981d94b" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret" columnName="velocity" filter="&quot;assetId&quot;='Pipe1_ret' AND &quot;portId&quot;='935fb733-9f76-4a8d-8899-1ad8689a4b12'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="689cda98-397f-4262-abd3-ba66673171d4"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="f1d616d0-3ef6-42e3-8847-f59c6b22078b" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret" columnName="pressure_loss" filter="&quot;assetId&quot;='Pipe1_ret' AND &quot;portId&quot;='935fb733-9f76-4a8d-8899-1ad8689a4b12'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="ac67c080-fd36-4905-9059-44760b61af20"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="1e1dff2e-9f90-4220-a810-de026389c4f0" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret" columnName="pressure_loss_per_length" filter="&quot;assetId&quot;='Pipe1_ret' AND &quot;portId&quot;='935fb733-9f76-4a8d-8899-1ad8689a4b12'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="ac67c080-fd36-4905-9059-44760b61af20"/>
          </profile>
          <profile xsi:type="esdl:DataTableProfile" id="e79c816a-9db2-403b-b546-4e8f0e664621" startDate="2019-01-01T00:00:00.000000" endDate="2019-01-01T02:00:00.000000" tableName="0bd9cb08-2f69-4e97-8ac8-bd87b07e466a_ret" columnName="heat_loss" filter="&quot;assetId&quot;='Pipe1_ret' AND &quot;portId&quot;='935fb733-9f76-4a8d-8899-1ad8689a4b12'" schema="a001d321-658c-4e93-b66f-f9a34e537e1e" profileType="OUTPUT" configuration="43e0562f-affc-4b5f-ad71-1e3e45c9401d">
            <profileQuantityAndUnit xsi:type="esdl:QuantityAndUnitReference" reference="50d7ec86-bf09-480e-aad9-ab7581717ad2"/>
            <dataSource xsi:type="esdl:DataSource" id="74160957-2e12-4924-bde7-b4738518862f" name="Omotes simulator core run" description="This profile is a simulation results obtained with the Omotes simulator core" reference="https://simulator-core.readthedocs.io/en/latest/" releaseDate="2026-12-02T20:58:54.235808" version="0.9.1" license="GNU GENERAL PUBLIC LICENSE" author="Deltares/TNO" contactDetails="https://github.com/Project-OMOTES"/>
          </profile>
        </port>
      </asset>
      <KPIs xsi:type="esdl:KPIs" id="2188ad60-1308-48c6-9d62-e0f1fcb9399f">
        <kpi xsi:type="esdl:DistributionKPI" id="6f8f7d34-2259-4be1-a6c4-4157e9862680" name="High level cost breakdown [EUR]">
          <quantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="COST" unit="EURO"/>
          <distribution xsi:type="esdl:StringLabelDistribution">
            <stringItem xsi:type="esdl:StringItem" label="CAPEX (total)"/>
            <stringItem xsi:type="esdl:StringItem" label="OPEX (yearly)"/>
          </distribution>
        </kpi>
        <kpi xsi:type="esdl:DistributionKPI" id="5a47b2f9-cfd8-4fd2-8c47-be585d774e20" name="Energy breakdown [Wh]">
          <quantityAndUnit xsi:type="esdl:QuantityAndUnitType" physicalQuantity="ENERGY" unit="WATTHOUR"/>
          <distribution xsi:type="esdl:StringLabelDistribution">
            <stringItem xsi:type="esdl:StringItem" label="Production" value="45304006453344.0"/>
            <stringItem xsi:type="esdl:StringItem" label="Demand" value="45304006453343.98"/>
          </distribution>
        </kpi>
      </KPIs>
    </area>
  </instance>
</esdl:EnergySystem>
