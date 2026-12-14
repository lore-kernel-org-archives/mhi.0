Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220432;
	b=w3em+ReLSWl7lYpIk2a41B6zQ+sx10wZovrbUXix7/ekKwUF1nvQE92xqRbLYEVUKen8
	 A/bGVgbA6Bo0n6nfXsUgOMuBdWugbsK9HdhccO868z149Ma0Vb51UXeU5GNUy+6fgal+r
	 /Zax76kp4PgOaHUirTvrh5Cn5tOf68sXR9d0Vn/HRguZb6qjSYOWFHR08K9IaQ+SJOE9V
	 17aPA8hOsqBAZ2FgvoMiOioZtHFtAKAu8WMr2HD6NdjelP+sAmOAYfGnMfFwAmTXaQzmh
	 Zwv3irgzhUWo8xABQThggOGmjODbk622hulmftxYkBIl4g4icVj33ueenPNJSROZmPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220432;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=DoQePOH42J3+YE2Iw9gDJMpjgUEvGdNBJLgqeul4CkM=;
	b=a3IF/Qp/6r9OqHIPRJ73PHump1e/iz+uERJopJ5h+eKOdNx5GfEuVpaG7tPwJOLTz3T1
	 IPIYLLQAk5MB7GbyKugCZvYLRBTxWZVeHv5BJO2Q1ULwnsitBJO4G23TmL5V81dxtwX0/
	 jyNiAKVYv89TOHJ4gKsM0Xhm/gx7CfLbqpocgv4zL0XcT+Slz11yHMiD221itXQqevKbt
	 b+jiPdt4gUDjSpgefsPoSRwkzJO5/IZWwbwMjvPKBZN92g6Z5eNT2BhAamGcIrWwcToSJ
	 SSCcEmnILv2SwpO5SDpOQZ/W1VsLSS8oYrbZVRFldelsS+BAqRBRzdWbjiVK/yheK2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BOdIOoHY;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71269606A327
	for <mhi@lists.linux.dev>; Mon, 14 Dec 2026 03:53:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71269606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BOdIOoHY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797220431; x=1828756431;
  h=date:from:to:cc:subject:message-id;
  bh=1kuKrjM4i6NAYEw5tuOOYNH6YxfBSTgKcHWRMYQf8Eo=;
  b=BOdIOoHYA4RsKdV/swVn7QbUxwnPA3npPukQsxWLEL3pQ8melfdmZZD8
   cnt2tZlekty9rbKNjVwbcuksFtXdlVUXvg1EhbalHrBoA0kAwNqyhpin/
   rVxOWumgE/ahYgntTgX5ot7J/ZttIOF6MIp/5xQup86r8neBd74yDp3TC
   tUYRzzzL+PmxCOrbhFxCnZoEGlHQwhfV/ibfu8cmfLxXGA6vmWgSgXijq
   dBhRi7KSRkOyiTWloxoqKGEbUYKXOcEZb59aDZXKziXqSD0dS9Yl/RpQD
   QnjTemnCqqzz6ES3QPqUCpII3r1KPqOkEC1/KILJ6x5eEDq6IjBERSgQP
   w==;
X-CSE-ConnectionGUID: GKdNSHySRlO5z/KMNMe3UQ==
X-CSE-MsgGUID: 5V22voeZQTKSk0IN7lcmTw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="560022"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="560022"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 19:53:51 -0800
X-CSE-ConnectionGUID: PeFw190cSpWjmNjW1L9e4Q==
X-CSE-MsgGUID: IrNeayEIQSKqn5xsZIX8fw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16291647"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 13 Dec 2026 19:53:50 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcx8E-00000000FwP-374G;
	Mon, 14 Dec 2026 03:53:46 +0000
Date: Mon, 14 Dec 2026 11:52:51 +0800
From: kernel test robot <lkp@intel.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@linaro.org>
Cc: mhi@lists.linux.dev
Subject: [mani-mhi:mhi-next] BUILD SUCCESS
 2e0e254f096341899320821cfac61cb0a2f1e0ea
Message-ID: <20261214115251.SX5ZN41d-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/mani/mhi.git mhi-next
branch HEAD: 2e0e254f096341899320821cfac61cb0a2f1e0ea  bus: mhi: host: pci_generic: Use mhi_pm_suspend_force() for system suspend

elapsed time: 1751m

configs tested: 514
configs skipped: 3

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                    alldefconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261212    gcc-8.5.0
alpha        randconfig-2000-20261213    gcc-15.3.0
alpha        randconfig-2001-20261212    gcc-8.5.0
alpha        randconfig-2001-20261213    gcc-15.3.0
alpha        randconfig-2200-20261212    gcc-10.5.0 smatch
alpha        randconfig-2200-20261214    gcc-12.5.0 smatch
alpha       randconfig-r2107-20261212    clang-24   cocci
alpha       randconfig-r2302-20261212    gcc-15.3.0 sparse
alpha       randconfig-r2303-20261212    gcc-9.5.0  sparse
alpha       randconfig-r2307-20261214    gcc-16.2.0 sparse
alpha       randconfig-r2308-20261214    gcc-16.2.0 sparse
alpha       randconfig-r2309-20261212    gcc-9.5.0  sparse
arc                  axs103_defconfig    gcc-16.2.0
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261212    gcc-14.4.0
arc          randconfig-2000-20261214    gcc-8.5.0
arc          randconfig-2001-20261212    gcc-14.4.0
arc          randconfig-2001-20261214    gcc-8.5.0
arc          randconfig-2002-20261212    gcc-14.4.0
arc          randconfig-2002-20261214    gcc-8.5.0
arc          randconfig-2003-20261212    gcc-14.4.0
arc          randconfig-2003-20261214    gcc-8.5.0
arc          randconfig-2004-20261212    gcc-14.4.0
arc          randconfig-2004-20261214    gcc-8.5.0
arc          randconfig-2005-20261212    gcc-14.4.0
arc          randconfig-2005-20261214    gcc-8.5.0
arc          randconfig-2006-20261212    gcc-8.5.0
arc          randconfig-2006-20261213    clang-24
arc          randconfig-2007-20261212    gcc-8.5.0
arc          randconfig-2007-20261213    clang-24
arc          randconfig-2200-20261212    gcc-8.5.0  smatch
arc          randconfig-2200-20261213    gcc-15.3.0 smatch
arc         randconfig-r2103-20261212    gcc-9.5.0  cocci
arc         randconfig-r2109-20261212    gcc-15.3.0 cocci
arc         randconfig-r2300-20261212    gcc-9.5.0  sparse
arc                   tb10x_defconfig    clang-21
arm                         defconfig    gcc-16.2.0
arm               imx_v6_v7_defconfig    gcc-16.2.0
arm                   imxrt_defconfig    gcc-16.2.0
arm                  ixp4xx_defconfig    gcc-16.2.0
arm                 lpc18xx_defconfig    gcc-16.2.0
arm           milbeaut_m10v_defconfig    clang-21
arm                multi_v5_defconfig    gcc-16.2.0
arm                 mv78xx0_defconfig    gcc-16.2.0
arm                   omap1_defconfig    gcc-16.2.0
arm          randconfig-2000-20261212    gcc-9.5.0
arm          randconfig-2001-20261212    gcc-9.5.0
arm          randconfig-2002-20261212    gcc-9.5.0
arm          randconfig-2003-20261212    gcc-8.5.0
arm          randconfig-2003-20261213    clang-24
arm          randconfig-2004-20261212    gcc-8.5.0
arm          randconfig-2004-20261213    clang-24
arm          randconfig-2005-20261212    gcc-8.5.0
arm          randconfig-2005-20261213    clang-24
arm          randconfig-2006-20261212    gcc-8.5.0
arm          randconfig-2006-20261213    clang-24
arm          randconfig-2200-20261212    clang-24   smatch
arm          randconfig-2200-20261213    gcc-13.5.0 smatch
arm         randconfig-r2104-20261212    gcc-9.5.0  cocci
arm         randconfig-r2107-20261213    gcc-11.5.0 cocci
arm         randconfig-r2305-20261212    gcc-15.3.0 sparse
arm         randconfig-r2306-20261212    clang-17   sparse
arm         randconfig-r2308-20261212    clang-17   sparse
arm                   sama5_defconfig    gcc-16.2.0
arm                vexpress_defconfig    clang-21
arm                vexpress_defconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261212    gcc-9.5.0
arm64        randconfig-2001-20261212    gcc-9.5.0
arm64        randconfig-2002-20261212    gcc-9.5.0
arm64        randconfig-2003-20261212    gcc-14.4.0
arm64        randconfig-2003-20261214    gcc-16.2.0
arm64        randconfig-2004-20261212    gcc-14.4.0
arm64        randconfig-2004-20261214    gcc-16.2.0
arm64        randconfig-2005-20261212    gcc-14.4.0
arm64        randconfig-2005-20261214    gcc-16.2.0
arm64        randconfig-2006-20261212    gcc-14.4.0
arm64        randconfig-2006-20261214    gcc-16.2.0
arm64        randconfig-2200-20261212    gcc-8.5.0  smatch
arm64        randconfig-2200-20261213    gcc-16.2.0 smatch
arm64       randconfig-r2101-20261212    clang-22   cocci
arm64       randconfig-r2102-20261212    clang-22   cocci
arm64       randconfig-r2102-20261212    gcc-9.5.0  cocci
arm64       randconfig-r2304-20261212    gcc-9.5.0  sparse
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261212    gcc-16.2.0
csky         randconfig-2000-20261213    gcc-13.5.0
csky         randconfig-2001-20261212    gcc-16.2.0
csky         randconfig-2001-20261213    gcc-13.5.0
csky         randconfig-2002-20261212    gcc-14.4.0
csky         randconfig-2002-20261214    gcc-16.2.0
csky         randconfig-2003-20261212    gcc-14.4.0
csky         randconfig-2003-20261214    gcc-16.2.0
csky         randconfig-2200-20261212    gcc-10.5.0 smatch
csky         randconfig-2200-20261213    gcc-16.2.0 smatch
csky        randconfig-r2104-20261213    gcc-13     cocci
csky        randconfig-r2106-20261212    clang-23   cocci
csky        randconfig-r2306-20261214    gcc-16.2.0 sparse
csky        randconfig-r2307-20261212    gcc-15.3.0 sparse
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261212    gcc-16.2.0
hexagon      randconfig-2000-20261213    gcc-13.5.0
hexagon      randconfig-2001-20261212    gcc-16.2.0
hexagon      randconfig-2001-20261213    gcc-13.5.0
hexagon      randconfig-2002-20261212    clang-24
hexagon      randconfig-2002-20261213    clang-17
hexagon      randconfig-2003-20261212    clang-24
hexagon      randconfig-2003-20261213    clang-17
hexagon      randconfig-2200-20261212    clang-24   smatch
hexagon      randconfig-2200-20261213    clang-24   smatch
hexagon     randconfig-r2109-20261213    gcc-11.5.0 cocci
hexagon     randconfig-r2110-20261212    clang-23   cocci
hexagon     randconfig-r2110-20261212    gcc-8.5.0  cocci
hexagon     randconfig-r2110-20261213    gcc-11.5.0 cocci
hexagon     randconfig-r2111-20261212    clang-23   cocci
hexagon     randconfig-r2301-20261212    gcc-15.3.0 sparse
hexagon     randconfig-r2308-20261212    gcc-8.5.0  sparse
hexagon     randconfig-r2311-20261212    clang-17   sparse
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261212    clang-23
i386         randconfig-2001-20261212    clang-23
i386         randconfig-2002-20261212    clang-23
i386         randconfig-2003-20261212    clang-23
i386         randconfig-2004-20261212    clang-23
i386         randconfig-2005-20261212    clang-23
i386         randconfig-2006-20261212    clang-23
i386         randconfig-2006-20261213    clang-23
i386         randconfig-2007-20261212    clang-23
i386         randconfig-2007-20261213    clang-23
i386         randconfig-2008-20261212    clang-23
i386         randconfig-2008-20261213    clang-23
i386         randconfig-2009-20261212    clang-23
i386         randconfig-2009-20261213    clang-23
i386         randconfig-2010-20261212    clang-23
i386         randconfig-2010-20261213    clang-23
i386         randconfig-2011-20261212    clang-23
i386         randconfig-2011-20261213    clang-23
i386         randconfig-2012-20261212    clang-23
i386         randconfig-2012-20261213    clang-23
i386         randconfig-2100-20261212    clang-23   cocci
i386         randconfig-2100-20261213    clang-23   cocci
i386         randconfig-2101-20261212    clang-23   cocci
i386         randconfig-2101-20261213    clang-23   cocci
i386         randconfig-2102-20261212    clang-23   cocci
i386         randconfig-2102-20261213    clang-23   cocci
i386         randconfig-2103-20261212    clang-23   cocci
i386         randconfig-2103-20261213    clang-23   cocci
i386         randconfig-2104-20261212    clang-23   cocci
i386         randconfig-2104-20261213    clang-23   cocci
i386         randconfig-2105-20261212    clang-23   cocci
i386         randconfig-2105-20261213    clang-23   cocci
i386         randconfig-2200-20261212    gcc-14     smatch
i386         randconfig-2200-20261213    gcc-13     smatch
i386         randconfig-2300-20261212    clang-23   sparse
i386         randconfig-2300-20261213    clang-23   sparse
i386         randconfig-2301-20261212    clang-23   sparse
i386         randconfig-2301-20261213    clang-23   sparse
i386         randconfig-2302-20261212    clang-23   sparse
i386         randconfig-2302-20261213    clang-23   sparse
i386        randconfig-r2101-20261213    clang-24   cocci
i386        randconfig-r2103-20261213    gcc-13     cocci
i386        randconfig-r2310-20261214    gcc-16.2.0 sparse
i386        randconfig-r2311-20261214    gcc-16.2.0 sparse
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261212    gcc-10.5.0
loongarch    randconfig-2000-20261214    gcc-8.5.0
loongarch    randconfig-2001-20261212    gcc-10.5.0
loongarch    randconfig-2001-20261214    gcc-8.5.0
loongarch    randconfig-2002-20261212    clang-24
loongarch    randconfig-2002-20261213    clang-17
loongarch    randconfig-2003-20261212    clang-24
loongarch    randconfig-2003-20261213    clang-17
loongarch    randconfig-2200-20261212    clang-24   smatch
loongarch    randconfig-2200-20261213    gcc-16.2.0 smatch
loongarch   randconfig-r2103-20261212    gcc-16.2.0 cocci
loongarch   randconfig-r2109-20261212    clang-24   cocci
loongarch   randconfig-r2109-20261212    gcc-8.5.0  cocci
loongarch   randconfig-r2110-20261212    gcc-15.3.0 cocci
loongarch   randconfig-r2302-20261212    gcc-9.5.0  sparse
loongarch   randconfig-r2303-20261213    gcc-14.4.0 sparse
loongarch   randconfig-r2310-20261212    gcc-8.5.0  sparse
m68k                        defconfig    clang-22
m68k               m5329evb_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261212    gcc-8.5.0
m68k         randconfig-2000-20261213    gcc-15.3.0
m68k         randconfig-2001-20261212    gcc-8.5.0
m68k         randconfig-2001-20261213    gcc-15.3.0
m68k         randconfig-2200-20261212    gcc-15.3.0 smatch
m68k         randconfig-2200-20261213    gcc-8.5.0  smatch
m68k        randconfig-r2102-20261212    gcc-8.5.0  cocci
m68k        randconfig-r2107-20261212    gcc-8.5.0  cocci
m68k        randconfig-r2108-20261212    clang-23   cocci
m68k        randconfig-r2108-20261212    gcc-8.5.0  cocci
m68k        randconfig-r2111-20261212    gcc-8.5.0  cocci
m68k        randconfig-r2302-20261213    gcc-14.4.0 sparse
microblaze                  defconfig    clang-22
microblaze   randconfig-2000-20261212    gcc-8.5.0
microblaze   randconfig-2000-20261213    gcc-15.3.0
microblaze   randconfig-2001-20261212    gcc-8.5.0
microblaze   randconfig-2001-20261213    gcc-15.3.0
microblaze   randconfig-2200-20261212    gcc-8.5.0  smatch
microblaze   randconfig-2200-20261214    gcc-12.5.0 smatch
microblaze  randconfig-r2300-20261213    gcc-14.4.0 sparse
microblaze  randconfig-r2307-20261212    clang-17   sparse
mips             cu1000-neo_defconfig    clang-21
mips        econet_en751221_defconfig    gcc-16.2.0
mips                   ip30_defconfig    gcc-16.2.0
mips                   ip32_defconfig    clang-21
mips             loongson2k_defconfig    gcc-16.2.0
mips                  malta_defconfig    gcc-16.2.0
mips        malta_qemu_32r6_defconfig    gcc-16.2.0
mips         randconfig-2000-20261212    clang-24
mips         randconfig-2000-20261213    clang-24
mips         randconfig-2001-20261212    clang-24
mips         randconfig-2001-20261213    clang-24
mips         randconfig-2002-20261212    clang-24
mips         randconfig-2002-20261213    clang-24
mips         randconfig-2200-20261212    clang-19   smatch
mips         randconfig-2200-20261214    clang-24   smatch
mips        randconfig-r2105-20261213    clang-24   cocci
mips        randconfig-r2311-20261212    gcc-9.5.0  sparse
mips                  rb532_defconfig    clang-21
mips                   rs90_defconfig    gcc-16.2.0
nios2                 10m50_defconfig    clang-21
nios2                       defconfig    clang-22
nios2        randconfig-2000-20261212    gcc-10.5.0
nios2        randconfig-2000-20261214    gcc-8.5.0
nios2        randconfig-2001-20261212    gcc-10.5.0
nios2        randconfig-2001-20261214    gcc-8.5.0
nios2        randconfig-2002-20261212    clang-24
nios2        randconfig-2002-20261213    clang-17
nios2        randconfig-2003-20261212    clang-24
nios2        randconfig-2003-20261213    clang-17
nios2        randconfig-2200-20261212    gcc-10.5.0 smatch
nios2       randconfig-r2108-20261213    gcc-11.5.0 cocci
nios2       randconfig-r2111-20261212    gcc-15.3.0 cocci
nios2       randconfig-r2304-20261212    gcc-15.3.0 sparse
nios2       randconfig-r2304-20261212    gcc-9.5.0  sparse
nios2       randconfig-r2305-20261212    gcc-9.5.0  sparse
nios2       randconfig-r2309-20261212    gcc-15.3.0 sparse
nios2       randconfig-r2311-20261212    gcc-8.5.0  sparse
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261212    clang-24
openrisc     randconfig-2000-20261213    clang-24
openrisc     randconfig-2001-20261212    clang-24
openrisc     randconfig-2001-20261213    clang-24
openrisc     randconfig-2002-20261212    clang-24
openrisc     randconfig-2002-20261213    clang-24
openrisc     randconfig-2200-20261212    gcc-14.4.0 smatch
openrisc     randconfig-2200-20261213    gcc-11.5.0 smatch
openrisc    randconfig-r2102-20261213    gcc-13     cocci
openrisc    randconfig-r2104-20261212    clang-22   cocci
openrisc    randconfig-r2105-20261213    gcc-13     cocci
openrisc    randconfig-r2106-20261213    gcc-11.5.0 cocci
openrisc    randconfig-r2300-20261212    gcc-9.5.0  sparse
openrisc    randconfig-r2305-20261213    gcc-14.4.0 sparse
openrisc    randconfig-r2307-20261212    gcc-8.5.0  sparse
openrisc    randconfig-r2309-20261212    gcc-8.5.0  sparse
openrisc    randconfig-r2310-20261212    clang-17   sparse
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261212    gcc-10.5.0
parisc       randconfig-2000-20261214    gcc-8.5.0
parisc       randconfig-2001-20261212    gcc-10.5.0
parisc       randconfig-2001-20261214    gcc-8.5.0
parisc       randconfig-2002-20261212    clang-20
parisc       randconfig-2002-20261214    gcc-8.5.0
parisc       randconfig-2003-20261212    clang-20
parisc       randconfig-2003-20261214    gcc-8.5.0
parisc       randconfig-2200-20261212    gcc-12.5.0 smatch
parisc       randconfig-2200-20261213    gcc-13.5.0 smatch
parisc      randconfig-r2101-20261212    gcc-9.5.0  cocci
parisc      randconfig-r2101-20261213    gcc-13     cocci
parisc      randconfig-r2102-20261212    gcc-16.2.0 cocci
parisc      randconfig-r2104-20261213    clang-24   cocci
parisc      randconfig-r2302-20261212    gcc-9.5.0  sparse
parisc      randconfig-r2308-20261212    gcc-15.3.0 sparse
parisc64                    defconfig    clang-22
powerpc            adder875_defconfig    gcc-16.2.0
powerpc               eiger_defconfig    gcc-16.2.0
powerpc              mgcoge_defconfig    clang-21
powerpc             mpc83xx_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261212    gcc-8.5.0
powerpc      randconfig-2000-20261214    gcc-8.5.0
powerpc      randconfig-2001-20261212    gcc-8.5.0
powerpc      randconfig-2001-20261214    gcc-8.5.0
powerpc      randconfig-2002-20261212    gcc-8.5.0
powerpc      randconfig-2002-20261214    gcc-8.5.0
powerpc      randconfig-2003-20261212    clang-20
powerpc      randconfig-2003-20261214    gcc-8.5.0
powerpc      randconfig-2004-20261212    clang-20
powerpc      randconfig-2004-20261214    gcc-8.5.0
powerpc      randconfig-2200-20261213    clang-24   smatch
powerpc     randconfig-r2100-20261212    clang-22   cocci
powerpc     randconfig-r2301-20261212    gcc-9.5.0  sparse
powerpc     randconfig-r2307-20261212    gcc-9.5.0  sparse
powerpc            sam440ep_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261212    gcc-8.5.0
powerpc64    randconfig-2000-20261214    gcc-8.5.0
powerpc64    randconfig-2001-20261212    gcc-8.5.0
powerpc64    randconfig-2001-20261214    gcc-8.5.0
powerpc64    randconfig-2002-20261212    gcc-8.5.0
powerpc64    randconfig-2002-20261214    gcc-8.5.0
powerpc64    randconfig-2003-20261212    clang-20
powerpc64    randconfig-2003-20261214    gcc-8.5.0
powerpc64    randconfig-2004-20261212    clang-20
powerpc64    randconfig-2004-20261214    gcc-8.5.0
powerpc64    randconfig-2200-20261212    gcc-8.5.0  smatch
powerpc64    randconfig-2200-20261213    gcc-12.5.0 smatch
powerpc64   randconfig-r2100-20261212    gcc-16.2.0 cocci
powerpc64   randconfig-r2105-20261212    gcc-16.2.0 cocci
powerpc64   randconfig-r2111-20261212    clang-24   cocci
powerpc64   randconfig-r2301-20261213    gcc-14.4.0 sparse
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261212    gcc-11.5.0
riscv        randconfig-2000-20261213    gcc-8.5.0
riscv        randconfig-2001-20261212    gcc-11.5.0
riscv        randconfig-2001-20261213    gcc-8.5.0
riscv        randconfig-2002-20261212    gcc-11.5.0
riscv        randconfig-2002-20261213    gcc-8.5.0
riscv        randconfig-2003-20261212    gcc-11.5.0
riscv        randconfig-2003-20261213    gcc-8.5.0
riscv        randconfig-2004-20261212    gcc-11.5.0
riscv        randconfig-2004-20261213    gcc-8.5.0
riscv        randconfig-2005-20261212    gcc-11.5.0
riscv        randconfig-2005-20261213    gcc-8.5.0
riscv        randconfig-2006-20261212    gcc-11.5.0
riscv        randconfig-2007-20261212    gcc-11.5.0
riscv        randconfig-2200-20261212    gcc-15.3.0 smatch
riscv        randconfig-2200-20261213    clang-24   smatch
riscv       randconfig-r2106-20261212    clang-24   cocci
riscv       randconfig-r2106-20261212    gcc-8.5.0  cocci
riscv       randconfig-r2303-20261212    gcc-15.3.0 sparse
riscv       randconfig-r2309-20261214    gcc-16.2.0 sparse
riscv       randconfig-r2310-20261212    gcc-15.3.0 sparse
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261212    gcc-13.5.0
s390         randconfig-2000-20261213    clang-17
s390         randconfig-2000-20261214    clang-24
s390         randconfig-2001-20261212    gcc-13.5.0
s390         randconfig-2001-20261213    clang-17
s390         randconfig-2001-20261214    clang-24
s390         randconfig-2002-20261212    gcc-13.5.0
s390         randconfig-2002-20261213    clang-17
s390         randconfig-2002-20261214    clang-24
s390         randconfig-2003-20261212    gcc-13.5.0
s390         randconfig-2003-20261213    clang-17
s390         randconfig-2003-20261214    clang-24
s390         randconfig-2004-20261212    gcc-13.5.0
s390         randconfig-2004-20261213    clang-17
s390         randconfig-2004-20261214    clang-24
s390         randconfig-2005-20261212    gcc-13.5.0
s390         randconfig-2005-20261213    clang-17
s390         randconfig-2005-20261214    clang-24
s390         randconfig-2006-20261212    gcc-11.5.0
s390         randconfig-2007-20261212    gcc-11.5.0
s390         randconfig-2200-20261212    clang-17   smatch
s390        randconfig-r2100-20261212    gcc-9.5.0  cocci
s390        randconfig-r2102-20261213    clang-24   cocci
s390        randconfig-r2103-20261212    gcc-8.5.0  cocci
s390        randconfig-r2105-20261212    gcc-8.5.0  cocci
s390        randconfig-r2107-20261212    clang-23   cocci
s390        randconfig-r2107-20261212    gcc-15.3.0 cocci
s390        randconfig-r2111-20261213    gcc-11.5.0 cocci
s390        randconfig-r2306-20261212    gcc-9.5.0  sparse
s390        randconfig-r2310-20261212    gcc-9.5.0  sparse
sh                          defconfig    gcc-14
sh                  lboxre2_defconfig    gcc-16.2.0
sh           randconfig-2000-20261212    gcc-16.2.0
sh           randconfig-2000-20261213    gcc-13.5.0
sh           randconfig-2001-20261212    gcc-16.2.0
sh           randconfig-2001-20261213    gcc-13.5.0
sh           randconfig-2002-20261212    gcc-16.2.0
sh           randconfig-2002-20261213    gcc-13.5.0
sh           randconfig-2003-20261212    gcc-16.2.0
sh           randconfig-2003-20261213    gcc-13.5.0
sh           randconfig-2004-20261212    gcc-16.2.0
sh           randconfig-2004-20261213    gcc-13.5.0
sh           randconfig-2005-20261212    gcc-16.2.0
sh           randconfig-2005-20261213    gcc-13.5.0
sh           randconfig-2006-20261212    gcc-11.5.0
sh           randconfig-2007-20261212    gcc-11.5.0
sh           randconfig-2200-20261212    gcc-10.5.0 smatch
sh           randconfig-2200-20261213    gcc-16.2.0 smatch
sh          randconfig-r2100-20261212    gcc-8.5.0  cocci
sh          randconfig-r2100-20261213    gcc-13     cocci
sh          randconfig-r2104-20261212    gcc-16.2.0 cocci
sh          randconfig-r2110-20261212    clang-24   cocci
sh          randconfig-r2303-20261212    gcc-9.5.0  sparse
sh          randconfig-r2309-20261212    clang-17   sparse
sh                  rsk7203_defconfig    gcc-16.2.0
sh              rts7751r2d1_defconfig    gcc-16.2.0
sh                   se7619_defconfig    gcc-16.2.0
sh           secureedge5410_defconfig    gcc-16.2.0
sh             sh7710voipgw_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261212    gcc-8.5.0
sparc        randconfig-2000-20261213    clang-20
sparc        randconfig-2001-20261212    gcc-8.5.0
sparc        randconfig-2001-20261213    clang-20
sparc        randconfig-2002-20261212    clang-24
sparc        randconfig-2002-20261213    gcc-14
sparc        randconfig-2003-20261212    clang-24
sparc        randconfig-2003-20261213    gcc-14
sparc        randconfig-2200-20261212    gcc-16.2.0 smatch
sparc        randconfig-2200-20261213    gcc-15.3.0 smatch
sparc       randconfig-r2100-20261213    clang-24   cocci
sparc       randconfig-r2103-20261213    clang-24   cocci
sparc       randconfig-r2311-20261212    gcc-15.3.0 sparse
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261212    gcc-8.5.0
sparc64      randconfig-2000-20261213    clang-20
sparc64      randconfig-2001-20261212    gcc-8.5.0
sparc64      randconfig-2001-20261213    clang-20
sparc64      randconfig-2002-20261212    clang-24
sparc64      randconfig-2002-20261213    gcc-14
sparc64      randconfig-2003-20261212    clang-24
sparc64      randconfig-2003-20261213    gcc-14
sparc64      randconfig-2200-20261212    clang-24   smatch
sparc64      randconfig-2200-20261213    gcc-10.5.0 smatch
sparc64     randconfig-r2101-20261212    gcc-16.2.0 cocci
sparc64     randconfig-r2101-20261212    gcc-8.5.0  cocci
sparc64     randconfig-r2304-20261213    gcc-14.4.0 sparse
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261212    gcc-8.5.0
um           randconfig-2000-20261213    clang-20
um           randconfig-2001-20261212    gcc-8.5.0
um           randconfig-2001-20261213    clang-20
um           randconfig-2002-20261212    clang-24
um           randconfig-2002-20261213    gcc-14
um           randconfig-2003-20261212    clang-24
um           randconfig-2003-20261213    gcc-14
um           randconfig-2200-20261212    clang-24   smatch
um           randconfig-2200-20261213    clang-20   smatch
um          randconfig-r2103-20261212    clang-22   cocci
um          randconfig-r2104-20261212    gcc-8.5.0  cocci
um          randconfig-r2300-20261212    gcc-15.3.0 sparse
um          randconfig-r2301-20261212    gcc-9.5.0  sparse
um          randconfig-r2306-20261212    gcc-8.5.0  sparse
um                   x86_64_defconfig    gcc-14
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261212    clang-23
x86_64       randconfig-2000-20261213    clang-23
x86_64       randconfig-2001-20261212    clang-23
x86_64       randconfig-2001-20261213    clang-23
x86_64       randconfig-2002-20261212    clang-23
x86_64       randconfig-2002-20261213    clang-23
x86_64       randconfig-2003-20261212    clang-23
x86_64       randconfig-2003-20261213    clang-23
x86_64       randconfig-2004-20261212    clang-23
x86_64       randconfig-2004-20261213    clang-23
x86_64       randconfig-2005-20261212    clang-23
x86_64       randconfig-2005-20261213    clang-23
x86_64       randconfig-2006-20261212    clang-23
x86_64       randconfig-2006-20261213    gcc-14
x86_64       randconfig-2007-20261212    clang-23
x86_64       randconfig-2007-20261213    gcc-14
x86_64       randconfig-2008-20261212    clang-23
x86_64       randconfig-2008-20261213    gcc-14
x86_64       randconfig-2009-20261212    clang-23
x86_64       randconfig-2009-20261213    gcc-14
x86_64       randconfig-2010-20261212    clang-23
x86_64       randconfig-2010-20261213    gcc-14
x86_64       randconfig-2011-20261212    clang-23
x86_64       randconfig-2011-20261213    gcc-14
x86_64       randconfig-2100-20261212    clang-23   cocci
x86_64       randconfig-2100-20261213    clang-23   cocci
x86_64       randconfig-2101-20261212    clang-23   cocci
x86_64       randconfig-2101-20261213    clang-23   cocci
x86_64       randconfig-2102-20261212    clang-23   cocci
x86_64       randconfig-2102-20261213    clang-23   cocci
x86_64       randconfig-2103-20261212    clang-23   cocci
x86_64       randconfig-2103-20261213    clang-23   cocci
x86_64       randconfig-2104-20261212    clang-23   cocci
x86_64       randconfig-2104-20261213    clang-23   cocci
x86_64       randconfig-2105-20261212    clang-23   cocci
x86_64       randconfig-2105-20261213    clang-23   cocci
x86_64       randconfig-2200-20261212    clang-23   smatch
x86_64       randconfig-2200-20261213    gcc-14     smatch
x86_64       randconfig-2300-20261212    clang-23   sparse
x86_64       randconfig-2300-20261213    clang-23   sparse
x86_64       randconfig-2301-20261212    clang-23   sparse
x86_64       randconfig-2301-20261213    clang-23   sparse
x86_64       randconfig-2302-20261212    clang-23   sparse
x86_64       randconfig-2302-20261213    clang-23   sparse
x86_64      randconfig-r2105-20261212    clang-22   cocci
x86_64      randconfig-r2105-20261212    gcc-9.5.0  cocci
x86_64      randconfig-r2108-20261212    clang-24   cocci
x86_64      randconfig-r2108-20261212    gcc-15.3.0 cocci
x86_64      randconfig-r2109-20261212    clang-23   cocci
x86_64      randconfig-r2306-20261212    gcc-15.3.0 sparse
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa       randconfig-2000-20261212    gcc-16.2.0
xtensa       randconfig-2000-20261213    gcc-13.5.0
xtensa       randconfig-2001-20261212    gcc-16.2.0
xtensa       randconfig-2001-20261213    gcc-13.5.0
xtensa       randconfig-2002-20261212    clang-24
xtensa       randconfig-2002-20261213    gcc-14
xtensa       randconfig-2003-20261212    clang-24
xtensa       randconfig-2003-20261213    gcc-14
xtensa       randconfig-2200-20261212    gcc-8.5.0  smatch
xtensa       randconfig-2200-20261213    gcc-13.5.0 smatch
xtensa      randconfig-r2106-20261212    gcc-15.3.0 cocci
xtensa      randconfig-r2308-20261212    gcc-9.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
