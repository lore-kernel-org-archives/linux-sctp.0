Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093599;
	b=yYDi0vNLSYZTh246dmlLKve/aL6Wf9dh03AQPTCFIfgMTSa8TBIboaA9djjPZGPrRcfO
	 rSHLSXNzO85o/ALkIP3eaXzOZQybOeHEgqhqk7/sHZb6Gju+SbdEYmazEs5vCikPttQNg
	 pHju8w6l1o3HV9l/ijskdS5HvUDNTqap0MCdhC96EeIb3Cu76es4yLTP90EbZ+E86PlNb
	 mDo6wmWeS8qg7BI1E5+T87Fc7YdxuMZon0NFANCuP4GGNZnjobf3oBA75m86Hd082+RqK
	 pRAhEGJ8mG+0PGqEyy7vdwo5W418nK1ZgpYhXuhrxGhTSdmHc6AFYsyWbPxroChd79g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093599;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=P9n7c7nlvQU/SWJ3AinHrDHqOayzCCfpMO51FTH6kMc=;
	b=j5U3l8H9gVJ1E3dt1QHU0A357FzhTMweNHMGUGiNC7ILxpQymIxjX8c5T4dEWr87wGwu
	 TDsWlLwRNQYeP3mhBsdfliCuErtHBMuIJCM/0CnA+OKPF+eSBhr+2j78mSesrAFherG9y
	 RcFYqGInGAeClEwkCvJyH66ND/zksXzWz3IgfPRr5o1Nsoahm+rwFPCWbyn2E75ghWJqC
	 UOfxyE7te5p2ET/j5w59UOZzZGJCkLFBAc6m+IHQKhngh4CgvzjLz3Y3Ra3t840MhmYHG
	 e3IYyTAGJxC6rtYhs3JvXEADmdAH9aJN0o+hoSpihr5XCeF8EEujc0h0fsSaDgH0qdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mails.ucas.ac.cn;
	spf=pass smtp.mailfrom=mails.ucas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E07606A320;
	Tue,  1 Dec 2026 02:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E07606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mails.ucas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.ucas.ac.cn
Received: from localhost.localdomain (unknown [159.226.43.6])
	by APP-05 (Coremail) with SMTP id zQCowACXLrSHNg5rZVxUAg--.17911S2;
	Tue, 01 Dec 2026 10:52:55 +0800 (CST)
From: Xinyuan Zhao <zhaoxinyuan24@mails.ucas.ac.cn>
To: Xin Long <lucien.xin@gmail.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] sctp: WARNING in skb_trim() on partially pulled SCTP GSO skb
Date: Tue,  1 Dec 2026 10:52:49 +0800
Message-ID: <20261201025249.34954-1-zhaoxinyuan24@mails.ucas.ac.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <CADvbK_cvH4Jn1B2G6HG1Eur5po75j2Y9dG9D65BYwpOfZE6VZQ@mail.gmail.com>
References: <20261130022102.31794-1-zhaoxinyuan24@mails.ucas.ac.cn> <CADvbK_cvH4Jn1B2G6HG1Eur5po75j2Y9dG9D65BYwpOfZE6VZQ@mail.gmail.com>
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
X-CM-TRANSID:zQCowACXLrSHNg5rZVxUAg--.17911S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYl7k0a2IF6F4UM7kC6x804xWl14x267AK
	xVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26F1j
	6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIE14v26F
	4UJVW0owA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Cr1j6rxdM2vYz4IE04k24VAvwVAKI4Ir
	M2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjx
	v20xvE14v26r126r1DMcIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1l
	F7xvr2IYc2Ij64vIr41lc2xSY4AK67AK6r4UMxAIw28IcxkI7VAKI48JMxAqzxv26xkF7I
	0En4kS14v26r126r1DMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_
	Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwI
	xGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8
	JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcV
	C2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjxU46wZDUUUU
X-CM-SenderInfo: p2kd055lq13trqsuqzpdlo2hpxfd2hldfou0/

On Mon, Nov 30, 2026 at 9:44 PM Xin Long <lucien.xin@gmail.com> wrote:
>
> Hi, Xinyuan, Thanks for the report.
>
> I will also address this issue when posting the next version of this patch:
>
> https://lore.kernel.org/netdev/112afb6053d880d08bc768ecc72853357240ce29.1795789564.git.lucien.xin@gmail.com/#r
>
> Thanks.

Sounds great, thanks for looking into this!
Please feel free to CC me on the next version -- I'd be happy to test it
with the reproducer.

Best regards,
Xinyuan Zhao

