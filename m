Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956071;
	b=StiieZbBKvHHz9y0dgMTwDyW8rklCerBkVMJ6otKk8tlW9irtEmA3owLH80z77g6OFaI
	 5Fl8xsycZKm0bp7Ltc1tfo2uF4hxvfuGXCE0lz0TG6oNz0P4W8aHvNcQW7t9zw36BEoun
	 AG2SD/fvi8YA5MPxSzVtVGRkwmq5v8pS2vjcHY0s8HkkiGaOoUI/pCgP48MK5kSnJSy/+
	 gIyMEsg+kLmsi6ORpSutlm/i+8F3tqi5niTigeB1v1Aq2HXfpPurgIX33e6JZy3CUBjFZ
	 E9ABzx5O2TwgAWoP3vJADGe91XPQlSGzo3+xrvWdcvx4le54pPGZ4qm7RE20ZLkbUlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rlYT3C2F27MbclrpjKr+s9xrpClfKvWfQeabrqPKouw=;
	b=K5QiQEn1TW3ViPrtp0xsqbG80mLo9vfqo1qXAEoyECrCAtLxyp2ftvfpJ0xZMIGnIOsk
	 xvJuGzBdGZvMCzNEx3D6DRWJCYrVeV5z5yVejn4o/zEBDj3bsDyiPL2Bvceqx/obEVUVx
	 msKGP7PFgIq6O35nh1SbQNFI2DGExSlbY4fkRKh1fv2Nuiy9vNoQRQUBRFP1EfzVFAAsz
	 S+rmNQyL1Fj2HQ3tLHW95e6sszdViJQUKnkmFEUEcIygMnnduEaY/M/gLU3nmyCiSxPnX
	 9a0CWXKdCRCh7vvBHRbxDN/FBsYhqC09e/2gnQXfqkAWVQVEi5iVtvi6vKgmadM+4HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R5kYvl4p;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB45C606A31D
	for <linux-sctp@vger.kernel.org>; Fri, 11 Dec 2026 02:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB45C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R5kYvl4p
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f04bea9a93so2962245ad.3
        for <linux-sctp@vger.kernel.org>; Thu, 10 Dec 2026 18:27:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796956070; x=1797560870; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rlYT3C2F27MbclrpjKr+s9xrpClfKvWfQeabrqPKouw=;
        b=R5kYvl4pqwuYqI/1Qc1mfEB7CUn8yPe37I7jrb5E4tFJ7oR0y4+mLGnYv6lTsQCbWa
         WyN0XS1I4ZNnYb+pm2qQi6+IL0v3lCb/AutHWzh9X1kWKm/1SJALE16AE7RyWzF8gql9
         fhRGx/axk2cFuQI69qANrrbDLOWHYqC6ay+t41zc5vNnZTqckoMIdL8h8bgO4RF8bC1b
         RG2G+CQsV1hylqFburBBAZNkrdvkhUi541ifLI9TNf09SfCYonfaHjd8jhEyOHBKU7Lt
         ZzUiKqGLjefXEdIQoUt2uDdsKjUdr5vHZWrFioBr62X7NpZNINLSKY2S+TstKsoyXOE+
         B7GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956070; x=1797560870;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rlYT3C2F27MbclrpjKr+s9xrpClfKvWfQeabrqPKouw=;
        b=AxtljN76SVpws4bWFrXQcu8ZYR9piS7ep5KFAetHKXaMnMAEWeiRinDl7rUeQAFCvo
         Yr5f+jP0+GyaCEtXT6ZlNDIeJ6nk6Lr/85TPKB82TSK1ghapWiwjrZzVSQsxQBsEUqwu
         7Q0ZIsN7+FvbbUpajUjKcC/WC2j9vPulqTC2Btwwn3QNTt4MrhVjhZnbtOW/iG0R6Fay
         iWvLXftvWX5niKuKNEW64CXRpJgjp+8gd2A+60fj5yLA1V2cqp7QkosVfucv0XeLDso0
         aaFyD0CJWs737KOdnl+moc43x4wwJSNwzmi1InJwQQRIvyAlBvVCqXSeGX2a/NPjHJgy
         bUmQ==
X-Forwarded-Encrypted: i=1; AL+hErGxWyURZBbOUCrxwKaQ0rEPjkryn5Uwy5G4Gmw8ICvBgaiCX2yWl6Ktb+IACoSfYC397utaihu/bjnk@vger.kernel.org
X-Gm-Message-State: AB4q+uHnMIbbRyaV5R7uv0f59TifuR5XLlRcY16R4DAY1XvwfTtDtKea
	MGIhPbXq6keDwAktlBEladY2kBBjYZ0xIXzZzPANwsJKHKBzpXsJn9NL
X-Gm-Gg: AZFdTZcpT50JGdPH9La0GPkVfMKONiuAHsj7DDtS1h9NQeDUhwKBKs7YbgH2Ja5RcTp
	asP1Fr+IuaTsA1vrg+B7IoxZbr/inuUXFiYcPMTE5WXbpWr4iYZ1aXgwQaXzIzWXRmx8PcfHYV3
	0gnZyQCp1oPjMbk3wKGm4cZDAWbxr8MfLC4+/42tuF65IZQbxiD39v1ZJm+BFoii1CXAit+74YX
	lZpdtspt98q7dFwjAFirc8/LcM3izCxMcMfNWii2Gll+rtg0UoBe2/RN7z/mA3yrXUKYl+AblxR
	ZQZxqYP2NJBbGiOXV4RnbqWqgkW861AUrtAnVhs+M+6Y/ZfLz+w7tshY82gduLKqFFPQgXeUNn4
	yZY8h7FHxdqTfok024VU/zYzYcLQIHl8z49HI06RwUASwitNkoS+zr1bHkcYKOmeQWs62TZ8xiU
	kW2f6zsdjrAz5NroRRCEoEFubWXYiRZv/H4i2waXoXWBwSKZ+wNGctAmAS+lZVezXuhx9HyOJUT
	2p+GND1U4lT59PzlrRAVJPb+x5fE2leuBxYsJ5ALen14egFnq7utMN+RC699C3Mxxqe5lCbFz7d
	Yi+ElfKp3C1Vh8BJJ+Fc1iciuq0Vsis0CTpA23NhOQ==
X-Received: by 2002:a17:903:983:b0:2ea:de20:51cd with SMTP id d9443c01a7336-2f47b7e1cefmr12174025ad.9.1796956070163;
        Thu, 10 Dec 2026 18:27:50 -0800 (PST)
Received: from localhost.localdomain ([183.62.176.219])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990c6csm4888795ad.32.2026.12.10.18.27.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:27:48 -0800 (PST)
From: Yong Liu <pkfxxxing@gmail.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>
Cc: Jakub Kicinski <kuba@kernel.org>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v4] sctp: fix use-after-free after association migration
Date: Fri, 11 Dec 2026 10:26:37 +0800
Message-ID: <20261211022642.347627-1-pkfxxxing@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261120035521.2098757-1-pkfxxxing@gmail.com>
References: <20261120035521.2098757-1-pkfxxxing@gmail.com>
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

Hi,

A gentle ping on this fix. Xin has acked v4. Is there anything else I
should address before it can be applied to net?

Thanks,
Yong Liu
