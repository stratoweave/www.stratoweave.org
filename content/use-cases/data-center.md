+++
title = "Data Center"
description = "Provision multi-vendor EVPN-VXLAN data center fabrics, validate configuration changes, and monitor fabric health."
weight = 400

[extra.screenshot]
src = "images/use-cases/data-center.png"
alt = "DORSI dashboard showing four leaf switches connected to three spines, with all twelve uplinks and eight server connections up."
caption = "DORSI shows link and eBGP session status across a fabric running Nokia SR Linux, Cisco NX-OS, Juniper vJunos-Switch, and Arista cEOS."
width = 3380
height = 2156
+++

Modern data centers are composed of racks of servers interconnected by a
leaf-spine IP fabric. An overlay using e.g. EVPN-VXLAN extends virtual networks
across racks while keeping each tenant's traffic separate.

Whether your physical data center network provides just the underlay or is
also responsible for the overlay, StratoWeave provides a foundation for managing
your IP fabric. Its reference implementation,
the **[Data center ORchestration Sample for IP fabrics](https://github.com/stratoweave/dorsi) (DORSI)**,
demonstrates how layered transforms translate the underlay and overlay design into
configuration for switches from different vendors.

{{<demo_cta href="/demo/dorsi/" note="Runs in your browser on sample data - nothing to install. Includes a guided tour." />}}

## Configure the IP underlay

Define the leaf and spine switches and the links between them. DORSI supports
three-stage Clos fabrics as well as five-stage fabrics where super-spine
switches interconnect multiple pods.

StratoWeave's layered transforms derive loopback addresses and AS numbers
for the switches, then configure IP addressing and eBGP peering at both ends
of each fabric link. Vendor-specific transforms map this intent to
configuration for each vendor's platform which StratoWeave then applies over
the appropriate management protocol.

## Provision virtual networks for your tenants

Define each tenant's virtual networks and specify which servers connect to
each one. DORSI derives the VXLAN network identifiers (VNIs) and route targets
for the EVPN-VXLAN overlay. It configures each virtual network only on the
leaf switches that connect its servers.

To route traffic between a tenant's web and database subnets, assign both
networks to the same VRF and specify a gateway for each. DORSI configures
the same anycast gateway on every leaf switch that serves a given subnet.

## Migrate between vendors in phases

Start with one rack. Connect leaf switches from a new vendor to your
existing spines and verify connectivity to servers in other racks. In DORSI's
[four-vendor lab](https://github.com/stratoweave/dorsi/tree/main/test/fabric-3stage-mixed-all),
the same web and database networks span leaf switches from Nokia, Cisco,
Juniper, and Arista.

StratoWeave keeps your tenant network definitions separate from
vendor-specific switch configuration. You can reuse those definitions
as you change platforms, reducing vendor lock-in. Migrating one rack at a
time lets you keep existing switches in service until each rack is due for
a refresh. This protects your investment in the fabric and avoids a
lift-and-shift upgrade of the entire network.

## Monitor fabric health

The same transforms that configure the fabric also collect operational state
from the switches. DORSI correlates interface and eBGP session state at both
ends of each fabric link. It also compares the switch and port reported by
LLDP with the expected topology to identify cabling errors.

Use the web interface to see which uplinks are still available on each leaf
switch and which servers have lost connectivity or redundancy. If anyone
changes a managed setting directly on a switch, DORSI detects the configuration
drift and can restore the intended configuration.
