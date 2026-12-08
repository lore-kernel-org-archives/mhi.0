Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701237;
	b=kSsU1p+T1dx1ZJT5vib7dIYv5Ma5FiuMKTV1PT0rm6EGW4rCyCKl+IkaADTneSgcmndx
	 7f0Df54PTLzxzofVwtFtp+T2tbHfVDxoeF7EddyT2/1Q9mY34UfPK4u9a+qGXZfCpfyn5
	 OPVdN1zr7KzORUS5YUo4Lf2sK4uXQ5PoQyN7dXHEcWXSihbhnUBDU4F8edaH1c5cz0oGr
	 Nn1OWRIy/ERhPXAdix7UAXTk7D276BobXCGF9NBKss+wqERhF+kCBvt8Nma6URwk5LZ0W
	 iNPDShiVsVdbgtySwwKpZVea8vJVOJIwoC4aRxKMhIdcjtusZIJyO/Me+O/aqeh8LZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701237;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=5BlYtcFEy15SHdzHMzsHoY4IcduXHg9WzMRcwcdQBk0=;
	b=MujwUFAZgnNJgt5m68nlmeOTSXP+bk0bNEdY7yzJmL4OvMxfUBkQ6BYtjg5hawJoHqhW
	 VjY39vGd1h0KPITMNPQr6tdZxBuJ/qHOa83SJrKsxSno7LJmjesbsuNVQ2rwyWDEzHDM1
	 ji42dTWUI1Pn5d3HyijKXATeyF9iONdWVra66RZDfKoVnib5TOmuIuwpXYo8ngMqH6nhl
	 89NRejXkU5W3Zp3rItyOf0clZT3zGh4LuOqAcLice39jwthKyIHu9PQHQQzRrV0eYTumE
	 x0pZirAlbLH3P561CsporDkb5VTGzuAOrl5njBG29hi8LJtSFTOwvgtWrP3RD5WAlKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eehmH0B3;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F8E606A32F
	for <mhi@lists.linux.dev>; Tue,  8 Dec 2026 03:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3F8E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eehmH0B3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796701237; x=1828237237;
  h=date:from:to:cc:subject:message-id;
  bh=5BlYtcFEy15SHdzHMzsHoY4IcduXHg9WzMRcwcdQBk0=;
  b=eehmH0B3Ri2DBTrSv+46QoBC78QYT9LWJ0cFCuNz5OieWsYDio5nV81K
   NMoQn7PUMEe1GFOMEXqtTfIGzlirkKXVGYWRC4S3WwkmQ/VBW6h5pZVif
   ndIaJezKgQhdzGxFCMJPXbiUFt3T5A7JkiquGpvpxXt61TrHJ/+IGBmZU
   aJHnKjov3D5Pr7EJjLs4O7AYeOiNWXGrk8TpZo/YF/A7iAA4C+/AXm4Yb
   u90XJ2vnEwrsMEfNjRp4PbFIHjTFLhIvG0XA4vYC/FZGrdn8FpGTG6vHa
   xNB+DvDpERPGrlhdTKvuBJqLCp8nTE+QZWxw8LO5DkTdOFe+dqqAbZgSY
   A==;
X-CSE-ConnectionGUID: Bi278tWxQqacpvmXO+Mwow==
X-CSE-MsgGUID: m3QBGJ/fRe+CM5oVv5mTIg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5489696"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5489696"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 19:40:36 -0800
X-CSE-ConnectionGUID: Eo4GiMheRduBiw0L9RyshQ==
X-CSE-MsgGUID: hKB3LxPPSDK8Jm3Kn71/nw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15254315"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 07 Dec 2026 19:40:35 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xam48-00000001r3x-3Psd;
	Tue, 08 Dec 2026 03:40:32 +0000
Date: Tue, 08 Dec 2026 11:40:07 +0800
From: kernel test robot <lkp@intel.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@linaro.org>
Cc: mhi@lists.linux.dev
Subject: [mani-mhi:mhi-next] BUILD SUCCESS
 5f7766a324241bcc871105feed251c1e17425767
Message-ID: <20261208114007.iMPC2Rc7-lkp@intel.com>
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
branch HEAD: 5f7766a324241bcc871105feed251c1e17425767  bus: mhi: host: pci_generic: Add override config for generic SDX65

elapsed time: 1031m

configs tested: 357
configs skipped: 8

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261207    gcc-10.5.0
alpha                 randconfig-2001-20261207    gcc-10.5.0
alpha                 randconfig-2200-20261207    gcc-10.5.0 smatch
alpha                randconfig-r2109-20261207    gcc-14     cocci
alpha                randconfig-r2109-20261207    gcc-14.4.0 cocci
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-2000-20261207    gcc-12.5.0
arc                   randconfig-2001-20261207    gcc-12.5.0
arc                   randconfig-2002-20261207    gcc-12.5.0
arc                   randconfig-2003-20261207    gcc-12.5.0
arc                   randconfig-2004-20261207    gcc-12.5.0
arc                   randconfig-2005-20261207    gcc-12.5.0
arc                   randconfig-2006-20261207    gcc-16.2.0
arc                   randconfig-2007-20261207    gcc-16.2.0
arc                   randconfig-2200-20261207    gcc-8.5.0  smatch
arc                  randconfig-r2105-20261207    clang-17   cocci
arc                  randconfig-r2106-20261207    gcc-8.5.0  cocci
arc                  randconfig-r2108-20261207    gcc-8.5.0  cocci
arc                            tb10x_defconfig    gcc-16.2.0
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                   randconfig-2000-20261207    clang-24
arm                   randconfig-2001-20261207    clang-24
arm                   randconfig-2002-20261207    clang-24
arm                   randconfig-2003-20261207    gcc-16.2.0
arm                   randconfig-2004-20261207    gcc-16.2.0
arm                   randconfig-2005-20261207    gcc-16.2.0
arm                   randconfig-2006-20261207    gcc-16.2.0
arm                  randconfig-r2101-20261207    clang-17   cocci
arm                  randconfig-r2104-20261207    clang-17   cocci
arm                  randconfig-r2107-20261207    gcc-8.5.0  cocci
arm                  randconfig-r2109-20261207    gcc-8.5.0  cocci
arm                  randconfig-r2306-20261207    clang-17   sparse
arm                         realview_defconfig    gcc-16.2.0
arm                            tegra_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261207    gcc-10.5.0
arm64                 randconfig-1001-20261207    gcc-10.5.0
arm64                 randconfig-1002-20261207    gcc-10.5.0
arm64                 randconfig-1003-20261207    gcc-10.5.0
arm64                 randconfig-2000-20261207    clang-24
arm64                 randconfig-2001-20261207    clang-24
arm64                 randconfig-2002-20261207    clang-24
arm64                 randconfig-2200-20261207    gcc-8.5.0  smatch
arm64                randconfig-r2104-20261207    gcc-8.5.0  cocci
arm64                randconfig-r2110-20261207    gcc-8.5.0  cocci
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261207    gcc-10.5.0
csky                  randconfig-1001-20261207    gcc-10.5.0
csky                  randconfig-2000-20261207    clang-17
csky                  randconfig-2001-20261207    clang-17
csky                  randconfig-2200-20261207    gcc-14.4.0 smatch
csky                 randconfig-r2109-20261207    clang-24   cocci
csky                 randconfig-r2301-20261207    gcc-14     sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261207    clang-17
hexagon               randconfig-2001-20261207    clang-17
hexagon               randconfig-2002-20261207    gcc-8.5.0
hexagon               randconfig-2003-20261207    gcc-8.5.0
hexagon               randconfig-2200-20261207    clang-17   smatch
hexagon              randconfig-r2310-20261207    clang-17   sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261207    gcc-14
i386                  randconfig-1001-20261207    gcc-14
i386                  randconfig-1002-20261207    gcc-14
i386                  randconfig-1003-20261207    gcc-14
i386                  randconfig-1004-20261207    gcc-14
i386                  randconfig-1005-20261207    gcc-14
i386                  randconfig-1006-20261207    gcc-14
i386                  randconfig-2000-20261207    gcc-14
i386                  randconfig-2001-20261207    gcc-14
i386                  randconfig-2002-20261207    gcc-14
i386                  randconfig-2003-20261207    gcc-14
i386                  randconfig-2004-20261207    gcc-14
i386                  randconfig-2005-20261207    gcc-14
i386                  randconfig-2006-20261207    gcc-14
i386                  randconfig-2007-20261207    gcc-14
i386                  randconfig-2008-20261207    gcc-14
i386                  randconfig-2009-20261207    gcc-14
i386                  randconfig-2010-20261207    gcc-14
i386                  randconfig-2011-20261207    gcc-14
i386                  randconfig-2012-20261207    gcc-14
i386                  randconfig-2100-20261207    clang-22   cocci
i386                  randconfig-2101-20261207    clang-22   cocci
i386                  randconfig-2102-20261207    clang-22   cocci
i386                  randconfig-2103-20261207    clang-22   cocci
i386                  randconfig-2104-20261207    clang-22   cocci
i386                  randconfig-2105-20261207    clang-22   cocci
i386                  randconfig-2200-20261207    clang-22   smatch
i386                  randconfig-2300-20261207    clang-22   sparse
i386                  randconfig-2301-20261207    clang-22   sparse
i386                  randconfig-2302-20261207    clang-22   sparse
i386                 randconfig-r2107-20261207    clang-24   cocci
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261207    gcc-16.2.0
loongarch             randconfig-2001-20261207    gcc-16.2.0
loongarch             randconfig-2002-20261207    gcc-8.5.0
loongarch             randconfig-2003-20261207    gcc-8.5.0
loongarch             randconfig-2200-20261207    clang-24   smatch
loongarch            randconfig-r2105-20261207    gcc-16.2.0 cocci
loongarch            randconfig-r2105-20261207    gcc-8.5.0  cocci
loongarch            randconfig-r2300-20261207    gcc-14     sparse
loongarch            randconfig-r2302-20261207    gcc-14     sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261207    gcc-10.5.0
m68k                  randconfig-2001-20261207    gcc-10.5.0
m68k                  randconfig-2200-20261207    gcc-11.5.0 smatch
m68k                 randconfig-r2111-20261207    gcc-14     cocci
m68k                 randconfig-r2111-20261207    gcc-8.5.0  cocci
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261207    gcc-10.5.0
microblaze            randconfig-2001-20261207    gcc-10.5.0
microblaze           randconfig-r2106-20261207    gcc-14     cocci
microblaze           randconfig-r2110-20261207    gcc-8.5.0  cocci
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                  randconfig-2000-20261207    gcc-16.2.0
mips                  randconfig-2001-20261207    gcc-16.2.0
mips                  randconfig-2002-20261207    gcc-16.2.0
mips                  randconfig-2200-20261207    gcc-8.5.0  smatch
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261207    gcc-16.2.0
nios2                 randconfig-2001-20261207    gcc-16.2.0
nios2                 randconfig-2002-20261207    gcc-8.5.0
nios2                 randconfig-2003-20261207    gcc-8.5.0
nios2                 randconfig-2200-20261207    gcc-8.5.0  smatch
nios2                randconfig-r2107-20261207    gcc-14.4.0 cocci
nios2                randconfig-r2303-20261207    gcc-14     sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261207    gcc-16.2.0
openrisc              randconfig-2001-20261207    gcc-16.2.0
openrisc              randconfig-2002-20261207    gcc-16.2.0
openrisc              randconfig-2200-20261207    gcc-16.2.0 smatch
openrisc             randconfig-r2103-20261207    gcc-8.5.0  cocci
openrisc             randconfig-r2104-20261207    gcc-16.2.0 cocci
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                            allyesconfig    gcc-16.2.0
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-2000-20261207    gcc-16.2.0
parisc                randconfig-2001-20261207    gcc-16.2.0
parisc                randconfig-2002-20261207    gcc-14.4.0
parisc                randconfig-2003-20261207    gcc-14.4.0
parisc                randconfig-2200-20261207    gcc-16.2.0 smatch
parisc64                             defconfig    clang-24
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                       chrp32_defconfig    gcc-16.2.0
powerpc                       ep88xc_defconfig    gcc-16.2.0
powerpc               randconfig-2000-20261207    gcc-8.5.0
powerpc               randconfig-2001-20261207    gcc-8.5.0
powerpc               randconfig-2002-20261207    gcc-8.5.0
powerpc               randconfig-2003-20261207    gcc-14.4.0
powerpc               randconfig-2004-20261207    gcc-14.4.0
powerpc               randconfig-2200-20261207    gcc-8.5.0  smatch
powerpc              randconfig-r2110-20261207    gcc-14     cocci
powerpc                          wii_defconfig    gcc-16.2.0
powerpc64             randconfig-2000-20261207    gcc-8.5.0
powerpc64             randconfig-2001-20261207    gcc-8.5.0
powerpc64             randconfig-2002-20261207    gcc-8.5.0
powerpc64             randconfig-2003-20261207    gcc-14.4.0
powerpc64             randconfig-2004-20261207    gcc-14.4.0
powerpc64             randconfig-2200-20261207    gcc-8.5.0  smatch
powerpc64            randconfig-r2111-20261207    clang-24   cocci
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261207    gcc-13.5.0
riscv                 randconfig-1001-20261207    gcc-13.5.0
riscv                 randconfig-2006-20261207    gcc-16.2.0
riscv                 randconfig-2007-20261207    gcc-16.2.0
riscv                 randconfig-2200-20261207    gcc-8.5.0  smatch
riscv                randconfig-r2102-20261207    gcc-16.2.0 cocci
riscv                randconfig-r2110-20261207    gcc-14.4.0 cocci
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261207    gcc-13.5.0
s390                  randconfig-1001-20261207    gcc-13.5.0
s390                  randconfig-2000-20261207    gcc-8.5.0
s390                  randconfig-2001-20261207    gcc-8.5.0
s390                  randconfig-2002-20261207    gcc-8.5.0
s390                  randconfig-2003-20261207    gcc-8.5.0
s390                  randconfig-2004-20261207    gcc-8.5.0
s390                  randconfig-2005-20261207    gcc-8.5.0
s390                  randconfig-2006-20261207    gcc-16.2.0
s390                  randconfig-2007-20261207    gcc-16.2.0
s390                  randconfig-2200-20261207    gcc-11.5.0 smatch
s390                 randconfig-r2100-20261207    gcc-8.5.0  cocci
s390                 randconfig-r2106-20261207    gcc-14.4.0 cocci
s390                 randconfig-r2108-20261207    clang-24   cocci
s390                 randconfig-r2108-20261207    gcc-14     cocci
s390                 randconfig-r2307-20261207    clang-17   sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                allyesconfig    gcc-16.2.0
sh                                   defconfig    gcc-14
sh                  kfr2r09-romimage_defconfig    gcc-16.2.0
sh                    randconfig-1000-20261207    gcc-13.5.0
sh                    randconfig-1001-20261207    gcc-13.5.0
sh                    randconfig-2000-20261207    gcc-16.2.0
sh                    randconfig-2001-20261207    gcc-16.2.0
sh                    randconfig-2002-20261207    gcc-16.2.0
sh                    randconfig-2003-20261207    gcc-16.2.0
sh                    randconfig-2004-20261207    gcc-16.2.0
sh                    randconfig-2005-20261207    gcc-16.2.0
sh                    randconfig-2006-20261207    gcc-16.2.0
sh                    randconfig-2007-20261207    gcc-16.2.0
sh                    randconfig-2200-20261207    gcc-10.5.0 smatch
sh                   randconfig-r2100-20261207    clang-17   cocci
sh                   randconfig-r2103-20261207    gcc-16.2.0 cocci
sh                   randconfig-r2108-20261207    gcc-14.4.0 cocci
sh                   randconfig-r2111-20261207    gcc-14.4.0 cocci
sh                   randconfig-r2305-20261207    gcc-14     sparse
sh                   randconfig-r2308-20261207    clang-17   sparse
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261207    clang-17
sparc                 randconfig-1001-20261207    clang-17
sparc                 randconfig-2000-20261207    gcc-14
sparc                 randconfig-2001-20261207    gcc-14
sparc                 randconfig-2002-20261207    gcc-16.2.0
sparc                 randconfig-2003-20261207    gcc-16.2.0
sparc                 randconfig-2200-20261207    gcc-14.4.0 smatch
sparc                randconfig-r2102-20261207    gcc-8.5.0  cocci
sparc                randconfig-r2110-20261207    clang-24   cocci
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261207    clang-17
sparc64               randconfig-1001-20261207    clang-17
sparc64               randconfig-2000-20261207    gcc-14
sparc64               randconfig-2001-20261207    gcc-14
sparc64               randconfig-2002-20261207    gcc-16.2.0
sparc64               randconfig-2003-20261207    gcc-16.2.0
sparc64               randconfig-2200-20261207    gcc-15.3.0 smatch
sparc64              randconfig-r2101-20261207    gcc-8.5.0  cocci
sparc64              randconfig-r2102-20261207    clang-17   cocci
sparc64              randconfig-r2106-20261207    clang-24   cocci
sparc64              randconfig-r2311-20261207    clang-17   sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261207    clang-17
um                    randconfig-1001-20261207    clang-17
um                    randconfig-2000-20261207    gcc-14
um                    randconfig-2001-20261207    gcc-14
um                    randconfig-2002-20261207    gcc-16.2.0
um                    randconfig-2003-20261207    gcc-16.2.0
um                    randconfig-2200-20261207    clang-24   smatch
um                   randconfig-r2100-20261207    gcc-16.2.0 cocci
um                   randconfig-r2101-20261207    gcc-16.2.0 cocci
um                   randconfig-r2103-20261207    clang-17   cocci
um                   randconfig-r2304-20261207    gcc-14     sparse
um                   randconfig-r2309-20261207    clang-17   sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261207    clang-22
x86_64      buildonly-randconfig-1000-20261208    gcc-14
x86_64      buildonly-randconfig-1001-20261207    clang-22
x86_64      buildonly-randconfig-1001-20261208    gcc-14
x86_64      buildonly-randconfig-1002-20261207    clang-22
x86_64      buildonly-randconfig-1002-20261208    gcc-14
x86_64      buildonly-randconfig-1003-20261207    clang-22
x86_64      buildonly-randconfig-1003-20261208    gcc-14
x86_64      buildonly-randconfig-1004-20261207    clang-22
x86_64      buildonly-randconfig-1004-20261208    gcc-14
x86_64      buildonly-randconfig-1005-20261207    clang-22
x86_64      buildonly-randconfig-1005-20261208    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261207    gcc-14
x86_64                randconfig-2001-20261207    gcc-14
x86_64                randconfig-2002-20261207    gcc-14
x86_64                randconfig-2003-20261207    gcc-14
x86_64                randconfig-2004-20261207    gcc-14
x86_64                randconfig-2005-20261207    gcc-14
x86_64                randconfig-2006-20261207    gcc-12
x86_64                randconfig-2007-20261207    gcc-12
x86_64                randconfig-2008-20261207    gcc-12
x86_64                randconfig-2009-20261207    gcc-12
x86_64                randconfig-2010-20261207    gcc-12
x86_64                randconfig-2011-20261207    gcc-12
x86_64                randconfig-2100-20261207    gcc-13     cocci
x86_64                randconfig-2101-20261207    gcc-13     cocci
x86_64                randconfig-2102-20261207    gcc-13     cocci
x86_64                randconfig-2103-20261207    gcc-13     cocci
x86_64                randconfig-2104-20261207    gcc-13     cocci
x86_64                randconfig-2105-20261207    gcc-13     cocci
x86_64                randconfig-2200-20261207    gcc-14     smatch
x86_64                randconfig-2300-20261207    clang-22   sparse
x86_64                randconfig-2301-20261207    clang-22   sparse
x86_64                randconfig-2302-20261207    clang-22   sparse
x86_64               randconfig-r2106-20261207    gcc-8.5.0  cocci
x86_64               randconfig-r2107-20261207    gcc-14     cocci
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
xtensa                           iss_defconfig    gcc-16.2.0
xtensa                randconfig-1000-20261207    clang-17
xtensa                randconfig-1001-20261207    clang-17
xtensa                randconfig-2000-20261207    clang-17
xtensa                randconfig-2001-20261207    clang-17
xtensa                randconfig-2002-20261207    gcc-16.2.0
xtensa                randconfig-2003-20261207    gcc-16.2.0
xtensa                randconfig-2200-20261207    gcc-16.2.0 smatch
xtensa               randconfig-r2108-20261207    gcc-8.5.0  cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
