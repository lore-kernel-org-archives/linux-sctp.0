Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798090122;
	b=HeOuygoy0N/udxTruJMIr7GqVIATVdHZ1OvJ3pWiwfsXqM+Kl22K3riuNsvuL/W0Yujx
	 ACiUeRUzZLHNP4NtkoCM39wDXVmhDjVqnraABTgHlas93DHO+iundcVUbrfn4pRLphWdj
	 kAFlmcOdx7J84Alnvkdz3GM7aRmNPSQ6g+28v53z1vqpJ4bIyBTXkvArCmEQBCAgpRAeH
	 O4jReHUH78UhvaOLa5QAonLN+3Fdvcg4p72jFTQNVNY9DnRF1VCWcAE8K1KR+MuBKRcI2
	 SUK8ABIPujLQ4i92tUdYDV87L3LntoiubqXFVAavO6VIfHmu3X4lKvjbaisqI7wjZ7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090122;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YIKpPh9bCRmCnzd01QTmifn2NnHCc3okVb7L6om3Fbc=;
	b=gUns8dMXUq3uo20EfS0UtwmoZhhL0SsxpN+wT3VfaAsqm/O8Qn/USa4RJ8NqPjQVa6BE
	 DzyJ39qomdjkZeqIShM/pTpwayL13vOPwo+GtSwAueON7ZFqtD3eUu2Q7uBQGJpfzJcMx
	 DKt8KTdtS+WFTFqwN0kUsnpQfsFanSolyFaBN5U2FVljA635sBlSAE1431qGm1aFlCMrG
	 3tFF59/QLwaiICLQq6/lnlNa4sVrFYpHb/O8GVcFNQfdRTQby0/yU3qexMBmGPEBF3Mpo
	 4Y4IPHeI/iPPs83nNVrCEt6YkyF/BUEHOlTbkac3OWBeS6G70eilg8KYk2d+TcjjIqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8BB8606A31A;
	Thu, 24 Dec 2026 05:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8BB8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: cc0f82feff5a11f19a56ed5b684f684d-20261224
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:d8a6efb2-2bd8-4c9e-9590-d7a8b165d0e0,IP:15,
	URL:0,TC:0,Content:0,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:-10
X-CID-INFO: VERSION:1.3.19,REQID:d8a6efb2-2bd8-4c9e-9590-d7a8b165d0e0,IP:15,UR
	L:0,TC:0,Content:0,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-10
X-CID-META: VersionHash:7db8b62,CLOUDID:4eb3a0f47964c7dca43aab375a072ad4,BulkI
	D:261224132823BX40GI76,BulkQuantity:0,SF:17|19|38|66|78|81|82|83|102|127|1
	36|153|865|898,TC:nil,Content:0|15|50|99,EDM:2|-100,IP:-2,URL:0,File:nil,R
	T:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DK
	P:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FSD,TF_CID_SPAM_SNR,TF_CID_SPAM_FAS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: cc0f82feff5a11f19a56ed5b684f684d-20261224
X-User: zhangminghui01@kylinos.cn
Received: from zmh-y9000p [(116.128.244.171)] by mailgw.kylinos.cn
	(envelope-from <zhangminghui01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1445362285; Thu, 24 Dec 2026 13:28:06 +0800
From: Minghui Zhang <zhangminghui01@kylinos.cn>
To: Austin Schuh <austin.linux@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v2 0/9] sctp: fix abandoned messages, late fragments and partial delivery
Date: Thu, 24 Dec 2026 13:27:21 +0800
Message-ID: <20261224052730.399509-1-zhangminghui01@kylinos.cn>
In-Reply-To: <20261221001551.3139473-1-austin.linux@gmail.com>
References: <20261221001551.3139473-1-austin.linux@gmail.com>
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Austin,

I tested this series on x86_64 in QEMU/KVM with virtme-ng.  I built two
kernels from c7e9456f54e0 with the same config.  The only kernel source
difference was this nine-patch series.

The new selftests were run from the patched tree against both kernels.

Unpatched kernel:
  sctp_inject.sh:  7/23 passed, 16 failed
  sctp_ifwdtsn.sh: 13/27 passed, 14 failed

Patched kernel:
  sctp_inject.sh:  23/23 passed
  sctp_ifwdtsn.sh: 27/27 passed

Both selftests passed in 5/5 repeated runs.  The HZ 100, 250 and 1000
builds passed with 1 and 4 vCPUs.  A KASAN, lockdep and kmemleak build
passed three runs without any net/sctp report.

The lksctp-tools IPv4 and IPv6 functional tests and sctp_vrf.sh passed
both before and after the series.  No tests were skipped.  Reverting
individual fixes made their corresponding test groups fail.

I did not run the ARM64 board tests here.

Tested-by: Minghui Zhang <zhangminghui01@kylinos.cn>
