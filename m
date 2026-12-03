Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292630;
	b=u16S0ZGEde4dqVb6xXJWz+Ft4g4mHgu5hsubmsa77lTN59DuC3rLZEXS0avQP0QXA0iu
	 SQOOzj+kYtV8Jdu9DvrPwgFt1vJKzMMvXW61EyrVtZ/6lqSaQpA/a9c+4kBQg7N5gKq0x
	 nTNzv+35kdf/SHiX79aMLnuxwa93PPR6JBIBmnaVzxjIqxb6v8WxMIA3y374tz4YVJ+Ti
	 f804udMB0W99RtY240GGBlwYxKoDzrjwp5VCOEj11BsWPfR0MbtGyF/3OfshSZp/ccw0E
	 i4OwWnVXOEsI0dCEoTmEjBd2FHALawTwHElSOe33CDR+okSWknh6P5u/kKR+JukIUcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292630;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=8eHp0EHa7XHhunnJ3clf7OgNPXsXwMCWml1BVrt8JLw=;
	b=e2f0WZjaznmKH6/0WaMJ7PiqglXRA4QJJjccBaSjR/kelEtgz2MB6orTtS/JljmHLQZ7
	 ebN58StZIKbGSTGU6bK9PAT/5HWk57yOjVuiKzsrGW9ez4h0QKWorwgWHRpABcdiM1hC5
	 GpVQbUwg68O6Xs7wFOgJwfMNhdGH6A1ilmCHSJGk0qvUo4cmjD7IuUX9slVbAjCa0xSCf
	 o/IkprtcfN8yB9Yj9sV0dLmq64SJY9SI8kMRNiQIlMsQi4knzVcniFqhV57BH7wAgg26U
	 hN5sUVIvk0jBr6lL6dPFs2ZMl7/NLjy7NpHUxTH4MjhozZGlqiWXW+rUjyohXuLRARA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLDbC9NV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55365606A322;
	Thu,  3 Dec 2026 10:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLDbC9NV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FBB21F00893;
	Thu,  3 Dec 2026 10:10:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796292630;
	bh=8eHp0EHa7XHhunnJ3clf7OgNPXsXwMCWml1BVrt8JLw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=aLDbC9NV981EXwBopbZwIVbKYGQgKW9MR9gF0gawLFY24chiod79IQhcQ42D6YV7X
	 YHJfz/mKiPIRGSJIrt0wZ07VFRKWRlTFvLjlyurF7CAZnDDhEg4O53bV+a6WmCZrU2
	 DS24eRFrZQMbZJCl7QUwHiyXSVBh9tvteQDoDFTXEj3I/wMB5Ee9N+AEq0n9VTb+2m
	 1r9YmByw5C2p0IzUbtIVILltEvo6o1bAPM8oHoXvt5kdKDtgF61UnRSJPZ7O1Ijmqo
	 xgGWekgILZVKHL/6X4MgRFq4Mbt4bJS5My5PUTfuy4e77xokzNS9+xQ7VveADcHnX8
	 Ij8MPVIFOywIA==
From: Manivannan Sadhasivam <mani@kernel.org>
To: jeff.hugo@oss.qualcomm.com, Muhammad Huda Nugroho <mhudan21@gmail.com>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261129175239.Kyoce%mhudan21@gmail.com>
References: <20261129175239.Kyoce%mhudan21@gmail.com>
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Enlarge the generic
 Qualcomm IP_HW0 rings to 512
Message-Id: <179629262791.35761.13448916196715355089.b4-ty@b4>
Date: Thu, 03 Dec 2026 15:40:27 +0530
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0


On Mon, 30 Nov 2026 00:52:39 +0700, Muhammad Huda Nugroho wrote:
> modem_qcom_v1_mhi_channels gives the hardware-accelerated IP_HW0 UL/DL
> channels 128 ring descriptors. On a Quectel RG520N-EB (SDX6x) behind a
> dual-core Cortex-A53 (IPQ5018) that is too shallow: under sustained
> downlink the DL ring drains faster than mhi_net's delayed-work refill can
> replenish it, the ring runs empty, and the modem's hardware DL engine then
> stops for good - rx frozen, tx still flowing, link still up, and nothing
> short of a modem reset recovers it. It wedged after 30-43k packets, a few
> tens of MB.
> 
> [...]

Applied, thanks!

[1/1] bus: mhi: host: pci_generic: Enlarge the generic Qualcomm IP_HW0 rings to 512
      commit: cc3a63ee69b35a0d81bad731c56557c083403856

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


