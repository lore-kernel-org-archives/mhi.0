Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360860;
	b=knHSSzG6Za9Cei2goicUWIHre1Xqjtgv+xuYUrmpur51eWkU+Bza4BGdk+vYdscpACAc
	 z78qXeGvJBIw3FEZpLQk3bIzyniWeytKqXVcn3IQJNkdiHPNmiNwdJH619HQF7CrVnxQC
	 ptJLTCDMMc6IllpYo96tVwO5FEjxwT6Q30tf1pWfxH885Nrpvg2CIO15vW2igROVRb5U9
	 lMN54U4ELYglrCE33a0XofIulXrHL0sx5bb0WjpFZEdJIPEQCg3ZNDI+WWGNXsIo5rDQa
	 QuzNynopBDJUnrv8BUZHOjJQ+uH4SVuDkluUnEk+YdS4x71mQx6jSSjWgQizVUU43Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360860;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=i6p3Y+67oijYtQLnCIzZLawJmW/qSN1oJEJWwnrjnOA=;
	b=v5R5i7dhS1KWh4e52e4HCPbZlsyRq3EHLgFyQBGyAQi3RyrYJyvQW/Yb4FijsLFLoBeu
	 GexHF71VfdzSWJxChybaHcXXdvHxNuHN+rZYU/CMNJFNL4j9EBLtHTHL/rFaI7htnTdrf
	 1t+JScvZQ2HDKCHMwFqP6lTOS0g3gqKiQOnau1yX3dRcbRlKGBpxBug5VwQua1XPZ29UW
	 Y1epBdxKPzMHWZN5c8qO3/KasrI0PluWRjLvc3dhKyuzVxcsU5olFjhRF14bEuKXs5NZj
	 ZqAfMdg2EWsdWTIVtWEqUWBh1ifLB9sha+j0TyMFfq1W+fqrXbYkDkTGGHJjVd8PEGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kj98Zi08;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 223B8606A322
	for <mhi@lists.linux.dev>; Fri,  4 Dec 2026 05:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 223B8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kj98Zi08
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796360860; x=1827896860;
  h=date:from:to:cc:subject:message-id;
  bh=i6p3Y+67oijYtQLnCIzZLawJmW/qSN1oJEJWwnrjnOA=;
  b=Kj98Zi080ZJ0SkUL3ivVMVSAWKJ1P0XKUJFxzT5nLWNFsfJxI8vWg8LA
   4H9ojzOslCwH8K7I4mgZhMWFLi3zXh2iosHm+FxiIvRTgWzbALGI6mLtn
   RGCtu1c8GhkdpR9bVaoKR4QjBeGmpCYDUipEh2OroYjA0Xw1U29g70aGG
   ghxK/NZBZgA2FN00fhX5YFqWXYB4FkiVQhZgO3yfQ23ODAjANi3rEGrV+
   7iqTda3Ci0RBH4zfV+bd+VPalJa2UBdppUVse/0jLYCk04Lo/DhsS4Xcl
   kyWV05R6rH9sO+qPWOUPKUk37rhTSq14hvwB8qqyRIiWFMhcDHHOwKYGL
   A==;
X-CSE-ConnectionGUID: r90LJ41ST/6mxu3cXFYP2A==
X-CSE-MsgGUID: LzqwxqdqRN6MP3meIFBsqw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5241423"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5241423"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 21:07:40 -0800
X-CSE-ConnectionGUID: PwTf3i5pQz+PzAnjBrku3g==
X-CSE-MsgGUID: 5jnrX3+bRvuVZW0ff82cQg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13989852"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa002.jf.intel.com with ESMTP; 03 Dec 2026 21:07:38 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZLWB-00000001jCZ-2eNg;
	Fri, 04 Dec 2026 05:07:35 +0000
Date: Fri, 04 Dec 2026 13:07:30 +0800
From: kernel test robot <lkp@intel.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@linaro.org>
Cc: mhi@lists.linux.dev
Subject: [mani-mhi:mhi-next] BUILD SUCCESS
 64c9db035277c424fdf8669e49c46c1225d8fd4a
Message-ID: <20261204130730.acsOJ6fI-lkp@intel.com>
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
branch HEAD: 64c9db035277c424fdf8669e49c46c1225d8fd4a  bus: mhi: host: pci_generic: Enlarge the generic Qualcomm IP_HW0 rings to 512

elapsed time: 919m

configs tested: 597
configs skipped: 11

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261203    gcc-8.5.0
alpha                 randconfig-2000-20261204    gcc-8.5.0
alpha                 randconfig-2001-20261203    gcc-8.5.0
alpha                 randconfig-2001-20261204    gcc-8.5.0
alpha                 randconfig-2200-20261203    gcc-8.5.0  smatch
alpha                randconfig-r2105-20261203    gcc-14.4.0 cocci
alpha                randconfig-r2311-20261203    clang-20   sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                      haps_hs_smp_defconfig    clang-17
arc                   randconfig-2000-20261203    gcc-12.5.0
arc                   randconfig-2000-20261204    gcc-15.3.0
arc                   randconfig-2001-20261203    gcc-12.5.0
arc                   randconfig-2001-20261204    gcc-15.3.0
arc                   randconfig-2002-20261203    gcc-12.5.0
arc                   randconfig-2002-20261204    gcc-15.3.0
arc                   randconfig-2003-20261203    gcc-12.5.0
arc                   randconfig-2003-20261204    gcc-15.3.0
arc                   randconfig-2004-20261203    gcc-12.5.0
arc                   randconfig-2004-20261204    gcc-15.3.0
arc                   randconfig-2005-20261203    gcc-12.5.0
arc                   randconfig-2005-20261204    gcc-15.3.0
arc                   randconfig-2200-20261203    gcc-8.5.0  smatch
arc                   randconfig-2200-20261204    gcc-8.5.0  smatch
arc                  randconfig-r2100-20261203    gcc-12.5.0 cocci
arc                  randconfig-r2100-20261203    gcc-14.4.0 cocci
arc                  randconfig-r2103-20261203    gcc-8.5.0  cocci
arc                  randconfig-r2105-20261204    clang-24   cocci
arc                  randconfig-r2301-20261203    gcc-11.5.0 sparse
arc                  randconfig-r2304-20261203    clang-22   sparse
arc                  randconfig-r2306-20261203    gcc-8.5.0  sparse
arm                                allnoconfig    gcc-16.2.0
arm                         clps711x_defconfig    clang-19
arm                                  defconfig    gcc-16.2.0
arm                        imx_v6_v7_defconfig    clang-24
arm                        imx_v6_v7_defconfig    gcc-16.2.0
arm                       jornada720_defconfig    clang-24
arm                          lpc32xx_defconfig    clang-17
arm                        multi_v4t_defconfig    clang-19
arm                        multi_v4t_defconfig    clang-24
arm                         multi_v5_defconfig    clang-19
arm                          mv78xx0_defconfig    clang-24
arm                   randconfig-2000-20261203    clang-24
arm                   randconfig-2000-20261204    gcc-15.3.0
arm                   randconfig-2001-20261203    clang-24
arm                   randconfig-2001-20261204    gcc-15.3.0
arm                   randconfig-2002-20261203    clang-24
arm                   randconfig-2002-20261204    gcc-15.3.0
arm                   randconfig-2200-20261203    clang-24   smatch
arm                   randconfig-2200-20261204    gcc-8.5.0  smatch
arm                  randconfig-r2102-20261203    clang-17   cocci
arm                  randconfig-r2102-20261203    gcc-15.3.0 cocci
arm                  randconfig-r2104-20261203    clang-17   cocci
arm                  randconfig-r2104-20261203    gcc-13.5.0 cocci
arm                  randconfig-r2105-20261203    gcc-12.5.0 cocci
arm                  randconfig-r2108-20261203    gcc-13.5.0 cocci
arm                  randconfig-r2303-20261203    gcc-16.2.0 sparse
arm                  randconfig-r2311-20261203    gcc-8.5.0  sparse
arm                         vexpress_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261204    clang-20
arm64                 randconfig-1001-20261204    clang-20
arm64                 randconfig-1002-20261204    clang-20
arm64                 randconfig-1003-20261204    clang-20
arm64                 randconfig-2000-20261203    clang-24
arm64                 randconfig-2000-20261204    gcc-15.3.0
arm64                 randconfig-2001-20261203    clang-24
arm64                 randconfig-2001-20261204    gcc-15.3.0
arm64                 randconfig-2002-20261203    clang-24
arm64                 randconfig-2002-20261204    gcc-15.3.0
arm64                 randconfig-2200-20261203    clang-21   smatch
arm64                 randconfig-2200-20261204    gcc-14.4.0 smatch
arm64                randconfig-r2101-20261203    clang-22   cocci
arm64                randconfig-r2109-20261203    gcc-8.5.0  cocci
arm64                randconfig-r2110-20261203    gcc-13.5.0 cocci
arm64                randconfig-r2111-20261203    gcc-13.5.0 cocci
arm64                randconfig-r2111-20261204    gcc-16.2.0 cocci
arm64                randconfig-r2305-20261203    gcc-9.5.0  sparse
arm64                randconfig-r2306-20261203    clang-19   sparse
csky                              alldefconfig    gcc-16.2.0
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261204    clang-20
csky                  randconfig-1001-20261204    clang-20
csky                  randconfig-2000-20261203    clang-24
csky                  randconfig-2000-20261204    clang-24
csky                  randconfig-2001-20261203    clang-24
csky                  randconfig-2001-20261204    clang-24
csky                  randconfig-2200-20261203    gcc-10.5.0 smatch
csky                  randconfig-2200-20261204    gcc-16.2.0 smatch
csky                 randconfig-r2102-20261203    gcc-14.4.0 cocci
csky                 randconfig-r2106-20261203    gcc-13.5.0 cocci
csky                 randconfig-r2109-20261203    gcc-11.5.0 cocci
csky                 randconfig-r2305-20261203    gcc-16.2.0 sparse
csky                 randconfig-r2311-20261203    gcc-14     sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261204    gcc-11.5.0
hexagon               randconfig-1001-20261204    gcc-11.5.0
hexagon               randconfig-2000-20261203    clang-24
hexagon               randconfig-2000-20261204    clang-24
hexagon               randconfig-2001-20261203    clang-24
hexagon               randconfig-2001-20261204    clang-24
hexagon               randconfig-2200-20261203    clang-17   smatch
hexagon               randconfig-2200-20261204    clang-17   smatch
hexagon              randconfig-r2103-20261203    gcc-12.5.0 cocci
hexagon              randconfig-r2104-20261203    gcc-14.4.0 cocci
hexagon              randconfig-r2105-20261203    gcc-13.5.0 cocci
hexagon              randconfig-r2108-20261204    gcc-16.2.0 cocci
hexagon              randconfig-r2110-20261204    gcc-16.2.0 cocci
hexagon              randconfig-r2302-20261203    clang-22   sparse
hexagon              randconfig-r2302-20261203    gcc-11.5.0 sparse
hexagon              randconfig-r2307-20261203    gcc-8.5.0  sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261204    gcc-14
i386        buildonly-randconfig-1001-20261204    gcc-14
i386        buildonly-randconfig-1002-20261204    gcc-14
i386        buildonly-randconfig-1003-20261204    gcc-14
i386        buildonly-randconfig-1004-20261204    gcc-14
i386        buildonly-randconfig-1005-20261204    gcc-14
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261204    gcc-14
i386                  randconfig-1001-20261204    gcc-14
i386                  randconfig-1002-20261204    gcc-14
i386                  randconfig-1003-20261204    gcc-14
i386                  randconfig-1004-20261204    gcc-14
i386                  randconfig-1005-20261204    gcc-14
i386                  randconfig-1006-20261204    gcc-14
i386                  randconfig-2000-20261203    gcc-14
i386                  randconfig-2000-20261204    gcc-14
i386                  randconfig-2001-20261203    gcc-14
i386                  randconfig-2001-20261204    gcc-14
i386                  randconfig-2002-20261203    gcc-14
i386                  randconfig-2002-20261204    gcc-14
i386                  randconfig-2003-20261203    gcc-14
i386                  randconfig-2003-20261204    gcc-14
i386                  randconfig-2004-20261203    gcc-14
i386                  randconfig-2004-20261204    gcc-14
i386                  randconfig-2005-20261203    gcc-14
i386                  randconfig-2005-20261204    gcc-14
i386                  randconfig-2100-20261203    gcc-14     cocci
i386                  randconfig-2100-20261204    gcc-14     cocci
i386                  randconfig-2101-20261203    gcc-14     cocci
i386                  randconfig-2101-20261204    gcc-14     cocci
i386                  randconfig-2102-20261203    gcc-14     cocci
i386                  randconfig-2102-20261204    gcc-14     cocci
i386                  randconfig-2103-20261203    gcc-14     cocci
i386                  randconfig-2103-20261204    gcc-14     cocci
i386                  randconfig-2104-20261203    gcc-14     cocci
i386                  randconfig-2104-20261204    gcc-14     cocci
i386                  randconfig-2105-20261203    gcc-14     cocci
i386                  randconfig-2105-20261204    gcc-14     cocci
i386                  randconfig-2200-20261203    gcc-14     smatch
i386                  randconfig-2200-20261204    gcc-14     smatch
i386                  randconfig-2300-20261203    gcc-14     sparse
i386                  randconfig-2301-20261203    gcc-14     sparse
i386                  randconfig-2302-20261203    gcc-14     sparse
i386                 randconfig-r2100-20261203    gcc-8.5.0  cocci
i386                 randconfig-r2100-20261204    clang-24   cocci
i386                 randconfig-r2104-20261204    clang-24   cocci
i386                 randconfig-r2107-20261203    gcc-16.2.0 cocci
i386                 randconfig-r2300-20261203    clang-17   sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch             randconfig-1000-20261204    gcc-11.5.0
loongarch             randconfig-1001-20261204    gcc-11.5.0
loongarch             randconfig-2000-20261203    gcc-16.2.0
loongarch             randconfig-2000-20261204    clang-24
loongarch             randconfig-2001-20261203    gcc-16.2.0
loongarch             randconfig-2001-20261204    clang-24
loongarch             randconfig-2200-20261203    clang-24   smatch
loongarch             randconfig-2200-20261204    clang-18   smatch
loongarch            randconfig-r2101-20261203    clang-17   cocci
loongarch            randconfig-r2103-20261203    gcc-13.5.0 cocci
loongarch            randconfig-r2103-20261203    gcc-8.5.0  cocci
loongarch            randconfig-r2105-20261203    clang-24   cocci
loongarch            randconfig-r2107-20261203    gcc-16.2.0 cocci
loongarch            randconfig-r2109-20261203    gcc-16.2.0 cocci
loongarch            randconfig-r2111-20261203    clang-22   cocci
loongarch            randconfig-r2308-20261203    gcc-14     sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                        m5249evb_defconfig    clang-17
m68k                         m5307c3_defconfig    clang-24
m68k                             mac_defconfig    gcc-16.2.0
m68k                           multi_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261203    gcc-8.5.0
m68k                  randconfig-2000-20261204    gcc-8.5.0
m68k                  randconfig-2001-20261203    gcc-8.5.0
m68k                  randconfig-2001-20261204    gcc-8.5.0
m68k                  randconfig-2200-20261203    gcc-11.5.0 smatch
m68k                  randconfig-2200-20261204    gcc-16.2.0 smatch
m68k                 randconfig-r2101-20261203    gcc-14.4.0 cocci
m68k                 randconfig-r2102-20261203    gcc-12.5.0 cocci
m68k                 randconfig-r2103-20261203    gcc-14.4.0 cocci
m68k                 randconfig-r2106-20261203    gcc-16.2.0 cocci
m68k                 randconfig-r2107-20261204    gcc-16.2.0 cocci
m68k                 randconfig-r2108-20261204    gcc-8.5.0  cocci
m68k                 randconfig-r2300-20261203    gcc-11.5.0 sparse
m68k                 randconfig-r2302-20261203    gcc-16.2.0 sparse
m68k                 randconfig-r2304-20261203    gcc-8.5.0  sparse
m68k                 randconfig-r2308-20261203    clang-20   sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze            randconfig-2000-20261203    gcc-8.5.0
microblaze            randconfig-2000-20261204    gcc-8.5.0
microblaze            randconfig-2001-20261203    gcc-8.5.0
microblaze            randconfig-2001-20261204    gcc-8.5.0
microblaze            randconfig-2200-20261203    gcc-8.5.0  smatch
microblaze            randconfig-2200-20261204    gcc-13.5.0 smatch
microblaze           randconfig-r2103-20261203    gcc-14.4.0 cocci
microblaze           randconfig-r2109-20261203    clang-22   cocci
microblaze           randconfig-r2110-20261203    gcc-8.5.0  cocci
microblaze           randconfig-r2304-20261203    gcc-16.2.0 sparse
microblaze           randconfig-r2307-20261203    gcc-14     sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                           malta_defconfig    gcc-16.2.0
mips                       malta_kvm_defconfig    clang-19
mips                       pic32mzda_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261203    gcc-16.2.0
mips                  randconfig-2000-20261204    gcc-15.3.0
mips                  randconfig-2001-20261203    gcc-16.2.0
mips                  randconfig-2001-20261204    gcc-15.3.0
mips                  randconfig-2002-20261203    gcc-16.2.0
mips                  randconfig-2002-20261204    gcc-15.3.0
mips                  randconfig-2200-20261203    clang-17   smatch
mips                  randconfig-2200-20261204    gcc-11.5.0 smatch
mips                 randconfig-r2100-20261203    gcc-8.5.0  cocci
mips                 randconfig-r2102-20261203    clang-24   cocci
mips                 randconfig-r2102-20261203    gcc-13.5.0 cocci
mips                 randconfig-r2102-20261204    clang-24   cocci
mips                 randconfig-r2104-20261203    gcc-8.5.0  cocci
mips                 randconfig-r2105-20261203    clang-17   cocci
mips                 randconfig-r2106-20261203    gcc-8.5.0  cocci
mips                 randconfig-r2111-20261203    gcc-8.5.0  cocci
mips                 randconfig-r2300-20261203    clang-22   sparse
mips                 randconfig-r2307-20261203    clang-19   sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                 randconfig-1000-20261204    gcc-11.5.0
nios2                 randconfig-1001-20261204    gcc-11.5.0
nios2                 randconfig-2000-20261203    gcc-16.2.0
nios2                 randconfig-2000-20261204    clang-24
nios2                 randconfig-2001-20261203    gcc-16.2.0
nios2                 randconfig-2001-20261204    clang-24
nios2                 randconfig-2200-20261203    gcc-10.5.0 smatch
nios2                 randconfig-2200-20261204    gcc-8.5.0  smatch
nios2                randconfig-r2101-20261203    clang-24   cocci
nios2                randconfig-r2101-20261203    gcc-12.5.0 cocci
nios2                randconfig-r2102-20261203    gcc-8.5.0  cocci
nios2                randconfig-r2109-20261203    gcc-13.5.0 cocci
nios2                randconfig-r2110-20261204    gcc-8.5.0  cocci
nios2                randconfig-r2111-20261204    gcc-8.5.0  cocci
nios2                randconfig-r2302-20261203    gcc-9.5.0  sparse
nios2                randconfig-r2303-20261203    gcc-8.5.0  sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261203    gcc-16.2.0
openrisc              randconfig-2000-20261204    gcc-15.3.0
openrisc              randconfig-2001-20261203    gcc-16.2.0
openrisc              randconfig-2001-20261204    gcc-15.3.0
openrisc              randconfig-2002-20261203    gcc-16.2.0
openrisc              randconfig-2002-20261204    gcc-15.3.0
openrisc              randconfig-2200-20261203    gcc-16.2.0 smatch
openrisc              randconfig-2200-20261204    gcc-9.5.0  smatch
openrisc             randconfig-r2100-20261203    gcc-15.3.0 cocci
openrisc             randconfig-r2103-20261203    clang-24   cocci
openrisc             randconfig-r2108-20261203    gcc-8.5.0  cocci
openrisc             randconfig-r2110-20261203    clang-22   cocci
openrisc             randconfig-r2305-20261203    gcc-11.5.0 sparse
openrisc             randconfig-r2308-20261203    clang-19   sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261203    gcc-8.5.0
parisc                randconfig-1000-20261204    gcc-9.5.0
parisc                randconfig-1001-20261203    gcc-8.5.0
parisc                randconfig-1001-20261204    gcc-9.5.0
parisc                randconfig-2000-20261203    gcc-16.2.0
parisc                randconfig-2000-20261204    clang-24
parisc                randconfig-2001-20261203    gcc-16.2.0
parisc                randconfig-2001-20261204    clang-24
parisc                randconfig-2200-20261203    gcc-16.2.0 smatch
parisc                randconfig-2200-20261204    gcc-11.5.0 smatch
parisc               randconfig-r2104-20261203    clang-22   cocci
parisc               randconfig-r2104-20261203    gcc-14.4.0 cocci
parisc               randconfig-r2106-20261204    gcc-16.2.0 cocci
parisc               randconfig-r2107-20261203    gcc-13.5.0 cocci
parisc               randconfig-r2109-20261203    gcc-16.2.0 cocci
parisc               randconfig-r2109-20261204    gcc-16.2.0 cocci
parisc               randconfig-r2109-20261204    gcc-8.5.0  cocci
parisc               randconfig-r2111-20261203    gcc-16.2.0 cocci
parisc               randconfig-r2301-20261203    gcc-8.5.0  sparse
parisc               randconfig-r2311-20261203    clang-19   sparse
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                       arches_defconfig    gcc-16.2.0
powerpc                      ep8248e_defconfig    gcc-16.2.0
powerpc                      kmeter1_defconfig    clang-17
powerpc                      kmeter1_defconfig    clang-19
powerpc                     mvme5100_defconfig    gcc-16.2.0
powerpc               randconfig-1000-20261203    gcc-8.5.0
powerpc               randconfig-1000-20261204    gcc-9.5.0
powerpc               randconfig-1001-20261203    gcc-8.5.0
powerpc               randconfig-1001-20261204    gcc-9.5.0
powerpc               randconfig-2000-20261203    gcc-8.5.0
powerpc               randconfig-2000-20261204    clang-17
powerpc               randconfig-2001-20261203    gcc-8.5.0
powerpc               randconfig-2001-20261204    clang-17
powerpc               randconfig-2002-20261203    gcc-8.5.0
powerpc               randconfig-2002-20261204    clang-17
powerpc               randconfig-2200-20261203    gcc-15.3.0 smatch
powerpc               randconfig-2200-20261204    clang-24   smatch
powerpc              randconfig-r2100-20261203    gcc-14.4.0 cocci
powerpc              randconfig-r2101-20261203    gcc-8.5.0  cocci
powerpc              randconfig-r2102-20261203    gcc-8.5.0  cocci
powerpc              randconfig-r2105-20261203    gcc-8.5.0  cocci
powerpc              randconfig-r2106-20261203    gcc-16.2.0 cocci
powerpc              randconfig-r2106-20261203    gcc-8.5.0  cocci
powerpc              randconfig-r2106-20261204    gcc-8.5.0  cocci
powerpc              randconfig-r2109-20261203    gcc-8.5.0  cocci
powerpc              randconfig-r2305-20261203    clang-17   sparse
powerpc              randconfig-r2305-20261203    clang-22   sparse
powerpc              randconfig-r2305-20261203    gcc-8.5.0  sparse
powerpc              randconfig-r2310-20261203    clang-19   sparse
powerpc                      redwood_defconfig    gcc-16.2.0
powerpc                      sequoia_defconfig    gcc-16.2.0
powerpc                   storcenter_defconfig    clang-19
powerpc                      tqm8540_defconfig    clang-24
powerpc                  xes_mpc85xx_defconfig    clang-19
powerpc64             randconfig-1000-20261203    gcc-8.5.0
powerpc64             randconfig-1000-20261204    gcc-9.5.0
powerpc64             randconfig-1001-20261203    gcc-8.5.0
powerpc64             randconfig-1001-20261204    gcc-9.5.0
powerpc64             randconfig-2000-20261203    gcc-8.5.0
powerpc64             randconfig-2000-20261204    clang-17
powerpc64             randconfig-2001-20261203    gcc-8.5.0
powerpc64             randconfig-2001-20261204    clang-17
powerpc64             randconfig-2002-20261203    gcc-8.5.0
powerpc64             randconfig-2002-20261204    clang-17
powerpc64             randconfig-2200-20261203    gcc-8.5.0  smatch
powerpc64             randconfig-2200-20261204    gcc-10.5.0 smatch
powerpc64            randconfig-r2100-20261203    gcc-13.5.0 cocci
powerpc64            randconfig-r2104-20261203    clang-24   cocci
powerpc64            randconfig-r2106-20261203    gcc-8.5.0  cocci
powerpc64            randconfig-r2110-20261203    gcc-11.5.0 cocci
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                     nommu_virt_defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261203    clang-22
riscv                 randconfig-2000-20261204    clang-17
riscv                 randconfig-2001-20261203    clang-22
riscv                 randconfig-2001-20261204    clang-17
riscv                 randconfig-2002-20261203    clang-22
riscv                 randconfig-2002-20261204    clang-17
riscv                 randconfig-2003-20261203    clang-22
riscv                 randconfig-2003-20261204    clang-17
riscv                 randconfig-2004-20261203    clang-22
riscv                 randconfig-2004-20261204    clang-17
riscv                 randconfig-2005-20261203    clang-22
riscv                 randconfig-2005-20261204    clang-17
riscv                 randconfig-2200-20261203    gcc-8.5.0  smatch
riscv                 randconfig-2200-20261204    gcc-8.5.0  smatch
riscv                randconfig-r2100-20261203    clang-17   cocci
riscv                randconfig-r2101-20261203    gcc-15.3.0 cocci
riscv                randconfig-r2103-20261203    clang-17   cocci
riscv                randconfig-r2103-20261204    clang-24   cocci
riscv                randconfig-r2108-20261203    gcc-11.5.0 cocci
riscv                randconfig-r2110-20261203    gcc-16.2.0 cocci
riscv                randconfig-r2111-20261203    gcc-11.5.0 cocci
riscv                randconfig-r2304-20261203    gcc-11.5.0 sparse
riscv                randconfig-r2310-20261203    clang-20   sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261203    gcc-11.5.0
s390                  randconfig-2000-20261204    gcc-8.5.0
s390                  randconfig-2001-20261203    gcc-11.5.0
s390                  randconfig-2001-20261204    gcc-8.5.0
s390                  randconfig-2002-20261203    gcc-11.5.0
s390                  randconfig-2002-20261204    gcc-8.5.0
s390                  randconfig-2003-20261203    gcc-11.5.0
s390                  randconfig-2003-20261204    gcc-8.5.0
s390                  randconfig-2004-20261203    gcc-11.5.0
s390                  randconfig-2004-20261204    gcc-8.5.0
s390                  randconfig-2005-20261203    gcc-11.5.0
s390                  randconfig-2005-20261204    gcc-8.5.0
s390                  randconfig-2200-20261203    clang-17   smatch
s390                  randconfig-2200-20261204    gcc-8.5.0  smatch
s390                 randconfig-r2100-20261203    clang-24   cocci
s390                 randconfig-r2101-20261203    gcc-13.5.0 cocci
s390                 randconfig-r2101-20261203    gcc-8.5.0  cocci
s390                 randconfig-r2101-20261204    clang-24   cocci
s390                 randconfig-r2103-20261203    clang-22   cocci
s390                 randconfig-r2105-20261203    gcc-8.5.0  cocci
s390                 randconfig-r2107-20261203    clang-22   cocci
s390                 randconfig-r2107-20261203    gcc-8.5.0  cocci
s390                 randconfig-r2108-20261203    gcc-16.2.0 cocci
s390                 randconfig-r2307-20261203    clang-20   sparse
s390                 randconfig-r2309-20261203    gcc-14     sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                         edosk7760_defconfig    gcc-16.2.0
sh                              espt_defconfig    clang-19
sh                                j2_defconfig    clang-17
sh                  kfr2r09-romimage_defconfig    clang-17
sh                           kfr2r09_defconfig    clang-17
sh                    randconfig-2000-20261203    gcc-12.5.0
sh                    randconfig-2000-20261204    gcc-11.5.0
sh                    randconfig-2001-20261203    gcc-12.5.0
sh                    randconfig-2001-20261204    gcc-11.5.0
sh                    randconfig-2002-20261203    gcc-12.5.0
sh                    randconfig-2002-20261204    gcc-11.5.0
sh                    randconfig-2003-20261203    gcc-12.5.0
sh                    randconfig-2003-20261204    gcc-11.5.0
sh                    randconfig-2004-20261203    gcc-12.5.0
sh                    randconfig-2004-20261204    gcc-11.5.0
sh                    randconfig-2005-20261203    gcc-12.5.0
sh                    randconfig-2005-20261204    gcc-11.5.0
sh                    randconfig-2200-20261203    gcc-10.5.0 smatch
sh                    randconfig-2200-20261204    gcc-9.5.0  smatch
sh                   randconfig-r2101-20261203    gcc-14.4.0 cocci
sh                   randconfig-r2106-20261203    gcc-11.5.0 cocci
sh                   randconfig-r2108-20261203    gcc-8.5.0  cocci
sh                   randconfig-r2110-20261203    gcc-8.5.0  cocci
sh                   randconfig-r2111-20261203    gcc-16.2.0 cocci
sh                   randconfig-r2310-20261203    gcc-8.5.0  sparse
sh                           rsk7201_defconfig    gcc-16.2.0
sh                       rts7751r2d1_defconfig    clang-17
sh                              sh03_defconfig    clang-24
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261204    clang-24
sparc                 randconfig-1001-20261204    clang-24
sparc                 randconfig-2000-20261203    clang-24
sparc                 randconfig-2000-20261204    gcc-14
sparc                 randconfig-2001-20261203    clang-24
sparc                 randconfig-2001-20261204    gcc-14
sparc                 randconfig-2200-20261203    gcc-14.4.0 smatch
sparc                 randconfig-2200-20261204    gcc-16.2.0 smatch
sparc                randconfig-r2100-20261203    clang-22   cocci
sparc                randconfig-r2300-20261203    gcc-16.2.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261204    clang-24
sparc64               randconfig-1001-20261204    clang-24
sparc64               randconfig-2000-20261203    clang-24
sparc64               randconfig-2000-20261204    gcc-14
sparc64               randconfig-2001-20261203    clang-24
sparc64               randconfig-2001-20261204    gcc-14
sparc64               randconfig-2200-20261203    clang-24   smatch
sparc64               randconfig-2200-20261204    gcc-8.5.0  smatch
sparc64              randconfig-r2104-20261203    gcc-12.5.0 cocci
sparc64              randconfig-r2105-20261203    gcc-15.3.0 cocci
sparc64              randconfig-r2108-20261203    clang-22   cocci
sparc64              randconfig-r2108-20261203    gcc-16.2.0 cocci
sparc64              randconfig-r2110-20261203    gcc-8.5.0  cocci
sparc64              randconfig-r2111-20261203    gcc-11.5.0 cocci
sparc64              randconfig-r2111-20261203    gcc-8.5.0  cocci
sparc64              randconfig-r2302-20261203    clang-17   sparse
sparc64              randconfig-r2308-20261203    gcc-8.5.0  sparse
sparc64              randconfig-r2309-20261203    gcc-8.5.0  sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261204    clang-24
um                    randconfig-1001-20261204    clang-24
um                    randconfig-2000-20261203    clang-24
um                    randconfig-2000-20261204    gcc-14
um                    randconfig-2001-20261203    clang-24
um                    randconfig-2001-20261204    gcc-14
um                    randconfig-2200-20261203    clang-18   smatch
um                    randconfig-2200-20261204    clang-21   smatch
um                   randconfig-r2106-20261203    gcc-11.5.0 cocci
um                   randconfig-r2107-20261203    gcc-8.5.0  cocci
um                   randconfig-r2110-20261203    gcc-11.5.0 cocci
um                   randconfig-r2110-20261203    gcc-16.2.0 cocci
um                   randconfig-r2303-20261203    clang-17   sparse
um                   randconfig-r2303-20261203    clang-22   sparse
um                   randconfig-r2309-20261203    clang-19   sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261203    gcc-13
x86_64      buildonly-randconfig-1001-20261203    gcc-13
x86_64      buildonly-randconfig-1002-20261203    gcc-13
x86_64      buildonly-randconfig-1003-20261203    gcc-13
x86_64      buildonly-randconfig-1004-20261203    gcc-13
x86_64      buildonly-randconfig-1005-20261203    gcc-13
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261204    clang-22
x86_64                randconfig-1001-20261204    clang-22
x86_64                randconfig-1002-20261204    clang-22
x86_64                randconfig-1003-20261204    clang-22
x86_64                randconfig-1004-20261204    clang-22
x86_64                randconfig-1005-20261204    clang-22
x86_64                randconfig-2000-20261203    gcc-14
x86_64                randconfig-2000-20261204    gcc-14
x86_64                randconfig-2001-20261203    gcc-14
x86_64                randconfig-2001-20261204    gcc-14
x86_64                randconfig-2002-20261203    gcc-14
x86_64                randconfig-2002-20261204    gcc-14
x86_64                randconfig-2003-20261203    gcc-14
x86_64                randconfig-2003-20261204    gcc-14
x86_64                randconfig-2004-20261203    gcc-14
x86_64                randconfig-2004-20261204    gcc-14
x86_64                randconfig-2005-20261203    gcc-14
x86_64                randconfig-2005-20261204    gcc-14
x86_64                randconfig-2100-20261203    clang-22   cocci
x86_64                randconfig-2100-20261204    gcc-14     cocci
x86_64                randconfig-2101-20261203    clang-22   cocci
x86_64                randconfig-2101-20261204    gcc-14     cocci
x86_64                randconfig-2102-20261203    clang-22   cocci
x86_64                randconfig-2102-20261204    gcc-14     cocci
x86_64                randconfig-2103-20261203    clang-22   cocci
x86_64                randconfig-2103-20261204    gcc-14     cocci
x86_64                randconfig-2104-20261203    clang-22   cocci
x86_64                randconfig-2104-20261204    gcc-14     cocci
x86_64                randconfig-2105-20261203    clang-22   cocci
x86_64                randconfig-2105-20261204    gcc-14     cocci
x86_64                randconfig-2200-20261203    gcc-14     smatch
x86_64                randconfig-2200-20261204    clang-22   smatch
x86_64                randconfig-2300-20261203    gcc-14     sparse
x86_64                randconfig-2301-20261203    gcc-14     sparse
x86_64                randconfig-2302-20261203    gcc-14     sparse
x86_64               randconfig-r2104-20261203    gcc-15.3.0 cocci
x86_64               randconfig-r2105-20261203    clang-22   cocci
x86_64               randconfig-r2106-20261203    clang-22   cocci
x86_64               randconfig-r2107-20261204    gcc-8.5.0  cocci
x86_64               randconfig-r2108-20261203    gcc-8.5.0  cocci
x86_64               randconfig-r2300-20261203    gcc-8.5.0  sparse
x86_64               randconfig-r2300-20261203    gcc-9.5.0  sparse
x86_64               randconfig-r2301-20261203    clang-22   sparse
x86_64               randconfig-r2303-20261203    gcc-9.5.0  sparse
x86_64               randconfig-r2304-20261203    clang-17   sparse
x86_64               randconfig-r2306-20261203    gcc-14     sparse
x86_64               randconfig-r2310-20261203    gcc-14     sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                        common_defconfig    clang-24
xtensa                   nommu_kc705_defconfig    gcc-16.2.0
xtensa                randconfig-1000-20261204    clang-24
xtensa                randconfig-1001-20261204    clang-24
xtensa                randconfig-2000-20261203    clang-24
xtensa                randconfig-2000-20261204    clang-24
xtensa                randconfig-2001-20261203    clang-24
xtensa                randconfig-2001-20261204    clang-24
xtensa                randconfig-2200-20261203    gcc-12.5.0 smatch
xtensa                randconfig-2200-20261204    gcc-11.5.0 smatch
xtensa               randconfig-r2102-20261203    clang-22   cocci
xtensa               randconfig-r2102-20261203    gcc-14.4.0 cocci
xtensa               randconfig-r2103-20261203    gcc-15.3.0 cocci
xtensa               randconfig-r2104-20261203    gcc-8.5.0  cocci
xtensa               randconfig-r2105-20261203    gcc-14.4.0 cocci
xtensa               randconfig-r2107-20261203    gcc-11.5.0 cocci
xtensa               randconfig-r2107-20261203    gcc-8.5.0  cocci
xtensa               randconfig-r2109-20261203    gcc-8.5.0  cocci
xtensa               randconfig-r2301-20261203    gcc-16.2.0 sparse
xtensa               randconfig-r2301-20261203    gcc-9.5.0  sparse
xtensa               randconfig-r2302-20261203    gcc-8.5.0  sparse
xtensa               randconfig-r2304-20261203    gcc-9.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
